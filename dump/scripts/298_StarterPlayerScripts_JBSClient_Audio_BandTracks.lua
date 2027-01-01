-- Decompiled with Potassium's decompiler.

local function need(p1, p2) -- Line: 50
    local v3 = p1:WaitForChild(p2, 10);

    if not v3 then
        error("BandTracks: " .. p2 .. " is missing", 0);
    end;

    return v3;
end;

local JBS = game:GetService("ReplicatedStorage"):WaitForChild("JBS", 10);

if not JBS then
    error("BandTracks: JBS is missing", 0);
end;

local Shared = JBS:WaitForChild("Shared", 10);

if not Shared then
    error("BandTracks: Shared is missing", 0);
end;

local Tracks = Shared:WaitForChild("Tracks", 10);

if not Tracks then
    error("BandTracks: Tracks is missing", 0);
end;

local l_require = require;
local Signal = Shared:WaitForChild("Signal", 10);

if not Signal then
    error("BandTracks: Signal is missing", 0);
end;

local v4 = l_require(Signal);
local l_require2 = require;
local Config = Shared:WaitForChild("Config", 10);

if not Config then
    error("BandTracks: Config is missing", 0);
end;

local u5 = l_require2(Config);
local l_require3 = require;
local BandLevels = Shared:WaitForChild("BandLevels", 10);

if not BandLevels then
    error("BandTracks: BandLevels is missing", 0);
end;

local u6 = l_require3(BandLevels);
local l_require4 = require;
local TrackPlan = Tracks:WaitForChild("TrackPlan", 10);

if not TrackPlan then
    error("BandTracks: TrackPlan is missing", 0);
end;

local u7 = l_require4(TrackPlan);
local l_require5 = require;
local TrackSense = Tracks:WaitForChild("TrackSense", 10);

if not TrackSense then
    error("BandTracks: TrackSense is missing", 0);
end;

local u8 = l_require5(TrackSense);
local l_require6 = require;
local TrackCheck = Tracks:WaitForChild("TrackCheck", 10);

if not TrackCheck then
    error("BandTracks: TrackCheck is missing", 0);
end;

local u9 = l_require6(TrackCheck);
local l_require7 = require;
local TrackBook = Tracks:WaitForChild("TrackBook", 10);

if not TrackBook then
    error("BandTracks: TrackBook is missing", 0);
end;

local u10 = l_require7(TrackBook);
local l_require8 = require;
local TrackLoader = script.Parent:WaitForChild("TrackLoader", 10);

if not TrackLoader then
    error("BandTracks: TrackLoader is missing", 0);
end;

local u11 = l_require8(TrackLoader);
local u12 = {
    Changed = v4.new()
};
local u13 = { "Cover", "TrackOwn", "TrackMiss", "TrackHeard", "TrackLetGo" };
local u14 = {
    phone = "phone",
    console = "console",
    pc = "PC"
};
local u15 = {
    Places = {
        Test = {
            Id = 104144081829376,
            On = true
        },
        Live = {
            Id = 115705328300641,
            On = false
        }
    },
    Default = {
        phone = "BandOwn",
        console = "BandOwn",
        pc = "Off"
    },
    ModeAttribute = "JBS_BandTracks",
    CheckAttribute = "JBS_TrackCheck",
    LoadOrder = { 3, 4, 2, 1 },
    LoadAtOnce = 2,
    LoadGive = 8,
    LeaderAt = 4,
    LeaderMax = 2,
    KeepFor = 10,
    GiveUp = {
        Songs = 3,
        Window = 4,
        Rest = 5
    },
    LeadLook = 0.35,
    GapRest = true,
    HornSection = "File",
    LevelTol = 0.001,
    ToneCheck = {
        Lo = 200,
        Hi = 5000
    },
    Report = {
        First = 3,
        Every = 10
    },
    Lead = 0.6,
    CommitMargin = 0.05,
    Guard = 0.025,
    Ramp = 0.025,
    LevelRamp = 0.05,
    Pad = 0.35,
    LookBars = 2,
    FloorMargin = 0.15,
    Rest = {
        Note = 0.07,
        Kit = 0.32,
        Mark = 0.4,
        Margin = 0.02
    },
    Level = 1,
    OwnLevel = 1,
    SoftLevel = 0.207,
    VoicesPerFile = 1,
    HornMiss = "Keep",
    RhythmChairs = {
        DRUMS = true,
        BASS = true,
        PIANO = true,
        GUITAR = true,
        ACCESSORY = true
    },
    StudioLocal = false,
    LengthTol = 0.05,
    StartTol = 0.06,
    SlipMax = 0.09,
    CatchUp = {
        From = 0.01,
        Till = 0.003,
        By = 0.006,
        Win = 0.5,
        Least = 12
    },
    DriftMax = 0.025,
    Dropout = {
        Quiet = 0.005,
        For = 0.7,
        Note = 0.5
    },
    SilentStop = 2,
    RewindLead = 0.3,
    PredictLead = {
        Every = 0.25,
        Ahead = 3,
        Step = 0.1
    },
    Teardown = 8,
    PrepPerFrame = 4,
    HeardMin = 0.06,
    DriftEvery = 0.25
};
u12.Defaults = u15;
local u16 = {
    Places = true,
    Default = true,
    LoadOrder = true,
    RhythmChairs = true
};
local u17 = {
    Fast = 0.02,
    Slow = 0.065
};
local u18 = {
    Env = nil,
    C = nil,
    Core = nil,
    Started = false,
    Busy = nil,
    Picked = nil,
    DefaultMode = nil,
    Watched = false,
    L = nil,
    St = nil,
    Count = nil,
    Vote = nil,
    MemBefore = nil,
    MemFirst = nil,
    Tones = nil,
    Songs = 0,
    Seen = nil,
    Song = nil,
    LastM = nil,
    Last = nil,
    Status = "Waiting for the next song.",
    FireAt = (-1 / 0),
    Dirty = false,
    Marks = nil,
    Rows = {},
    Steps = {},
    Offsets = {},
    Warned = {}
};
local u19 = nil;
local u20 = nil;
local u21 = nil;

local function realEnv() -- Line: 154
    -- upvalues: Shared (copy), u18 (copy)
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local SoundService = game:GetService("SoundService");
    local Stats = game:GetService("Stats");
    local LocalPlayer = Players.LocalPlayer;
    local script_Parent = script.Parent;
    local Core = script_Parent.Parent:WaitForChild("Core", 10);

    if not Core then
        error("BandTracks: Core is missing", 0);
    end;

    local Gameplay = script_Parent.Parent:WaitForChild("Gameplay", 10);

    if not Gameplay then
        error("BandTracks: Gameplay is missing", 0);
    end;

    local l_require9 = require;
    local AudioEngine = script_Parent:WaitForChild("AudioEngine", 10);

    if not AudioEngine then
        error("BandTracks: AudioEngine is missing", 0);
    end;

    local v22 = l_require9(AudioEngine);
    local l_require10 = require;
    local Songs = Shared:WaitForChild("Songs", 10);

    if not Songs then
        error("BandTracks: Songs is missing", 0);
    end;

    local u23 = l_require10(Songs);
    local v35 = {
        Studio = RunService:IsStudio(),
        PlaceId = game.PlaceId,
        Marks = true,
        SoundService = SoundService,

        Make = function(p24) -- Line: 169, Name: Make
            return Instance.new(p24);
        end,

        Layout = function(p25) -- Line: 172, Name: Layout
            return Enum.AudioChannelLayout[p25 or "Surround_5_1"];
        end,

        Large = function() -- Line: 175, Name: Large
            return Enum.AudioWindowSize.Large;
        end,

        Mixer = function() -- Line: 179, Name: Mixer
            -- upvalues: SoundService (copy)
            local success, result = pcall(SoundService.GetMixerTime, SoundService);

            if success and (type(result) == "number" and (result == result and (result ~= 0 and math.abs(result) <= 1000000000000))) then
                return result;
            end;

            return nil;
        end,

        Now = os.clock,

        Players = function() -- Line: 187, Name: Players
            -- upvalues: Players (copy)
            return #Players:GetPlayers();
        end,

        Attr = function(p26) -- Line: 190, Name: Attr
            -- upvalues: LocalPlayer (copy)
            return LocalPlayer:GetAttribute(p26);
        end,

        SetAttr = function(p27, p28) -- Line: 193, Name: SetAttr
            -- upvalues: LocalPlayer (copy)
            LocalPlayer:SetAttribute(p27, p28);
        end,

        OnAttr = function(p29, p30) -- Line: 196, Name: OnAttr
            -- upvalues: LocalPlayer (copy)
            LocalPlayer:GetAttributeChangedSignal(p29):Connect(p30);
        end,

        Root = function() -- Line: 199, Name: Root
            -- upvalues: SoundService (copy)
            return SoundService:FindFirstChild("JBS_Audio");
        end,

        Emitter = function(p31) -- Line: 202, Name: Emitter
            local v32 = workspace.Terrain:FindFirstChild("JBS_Chair_" .. p31);

            if v32 then
                v32 = v32:FindFirstChild("Emitter");
            end;

            return v32;
        end,

        CopyEmitter = function(p33, p34) -- Line: 207, Name: CopyEmitter
            p34.AudioInteractionGroup = p33.AudioInteractionGroup;
            p34:SetDistanceAttenuation(p33:GetDistanceAttenuation());
            p34:SetAngleAttenuation(p33:GetAngleAttenuation());

            return p33.Parent;
        end,

        ClearSpeakers = function() -- Line: 214, Name: ClearSpeakers
            for _, child in workspace.Terrain:GetChildren() do
                if string.sub(child.Name, 1, 10) == "JBS_Chair_" then
                    for _, child2 in child:GetChildren() do
                        if child2:IsA("AudioEmitter") and string.find(child2.Name, "_Speaker_", 1, true) then
                            child2:Destroy();
                        end;
                    end;
                end;
            end;
        end,

        AE = v22
    };
    local l_require11 = require;
    local HeldVoices = script_Parent:WaitForChild("HeldVoices", 10);

    if not HeldVoices then
        error("BandTracks: HeldVoices is missing", 0);
    end;

    v35.Held = l_require11(HeldVoices);
    local l_require12 = require;
    local Gameplay2 = Gameplay:WaitForChild("Gameplay", 10);

    if not Gameplay2 then
        error("BandTracks: Gameplay is missing", 0);
    end;

    v35.Gameplay = l_require12(Gameplay2);
    local l_require13 = require;
    local LeadRule = Gameplay:WaitForChild("LeadRule", 10);

    if not LeadRule then
        error("BandTracks: LeadRule is missing", 0);
    end;

    v35.LeadRule = l_require13(LeadRule);
    local l_require14 = require;
    local Conductor = script_Parent:WaitForChild("Conductor", 10);

    if not Conductor then
        error("BandTracks: Conductor is missing", 0);
    end;

    v35.Conductor = l_require14(Conductor);
    local l_require15 = require;
    local Clock = Core:WaitForChild("Clock", 10);

    if not Clock then
        error("BandTracks: Clock is missing", 0);
    end;

    v35.Clock = l_require15(Clock);
    local l_require16 = require;
    local Arranger = Shared:WaitForChild("Arranger", 10);

    if not Arranger then
        error("BandTracks: Arranger is missing", 0);
    end;

    v35.Arranger = l_require16(Arranger);
    local l_require17 = require;
    local SoloCast = Shared:WaitForChild("SoloCast", 10);

    if not SoloCast then
        error("BandTracks: SoloCast is missing", 0);
    end;

    v35.SoloCast = l_require17(SoloCast);
    local l_require18 = require;
    local Instruments = Shared:WaitForChild("Instruments", 10);

    if not Instruments then
        error("BandTracks: Instruments is missing", 0);
    end;

    v35.Instruments = l_require18(Instruments);
    local l_require19 = require;
    local OwnBeat = Shared:WaitForChild("OwnBeat", 10);

    if not OwnBeat then
        error("BandTracks: OwnBeat is missing", 0);
    end;

    v35.OwnBeat = l_require19(OwnBeat);

    function v35.Snap() -- Line: 236
        -- upvalues: u18 (ref)
        return u18.Core and u18.Core.Current;
    end;

    function v35.TimeLeft() -- Line: 239
        -- upvalues: u18 (ref)
        local v36 = u18.Core and u18.Core.TimeLeft();

        return v36;
    end;

    function v35.Title(p37) -- Line: 242
        -- upvalues: u23 (copy)
        local v38 = u23.ById[p37];

        if v38 then
            v38 = v38.Title;
        end;

        return v38;
    end;

    v35.Report = v22.Report;

    function v35.TotalMb() -- Line: 247
        -- upvalues: Stats (copy)
        return Stats:GetTotalMemoryUsageMb();
    end;

    function v35.MemTagged() -- Line: 250
        -- upvalues: Stats (copy)
        local success, result = pcall(function() -- Line: 251
            -- upvalues: Stats (ref)
            return Stats.MemoryTrackingEnabled;
        end);

        if success then
            success = result == true;
        end;

        return success;
    end;

    function v35.SoundsMb() -- Line: 256
        -- upvalues: Stats (copy)
        return Stats:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.Sounds) + Stats:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.StreamingSounds);
    end;

    function v35.FakeSolo() -- Line: 259
        -- upvalues: RunService (copy), LocalPlayer (copy)
        if not RunService:IsStudio() then
            return false;
        end;

        local Attribute = LocalPlayer:GetAttribute("JBS_FakeSolo");
        local v39;

        if type(Attribute) == "string" then
            v39 = Attribute ~= "";
        else
            v39 = false;
        end;

        return v39;
    end;

    v35.Print = print;
    v35.Warn = warn;

    return v35;
end;

local function envNow() -- Line: 271
    -- upvalues: u19 (ref), u18 (copy), realEnv (copy)
    if u19 then
        return u19;
    end;

    u18.Env = u18.Env or realEnv();

    return u18.Env;
end;

function u12.Clean(p40) -- Line: 281
    return string.gsub(tostring(p40), "Players%.[%w_]+", "Players.Player");
end;

local function warnOnce(p41, ...) -- Line: 286
    -- upvalues: u18 (copy), u19 (ref)
    if u18.Warned[p41] then
        return;
    end;

    u18.Warned[p41] = true;
    local v42 = u19 or u18.Env;
    local v43;

    if v42 and v42.Warn then
        v43 = v42.Warn;
    else
        v43 = warn;
    end;

    pcall(v43, "[JBS] band tracks:", ...);
end;

local function read(p44, ...) -- Line: 297
    if type(p44) ~= "function" then
        return nil;
    end;

    local success, result = pcall(p44, ...);

    if success then
        return result;
    end;

    return nil;
end;

local function readConfig() -- Line: 306
    -- upvalues: u5 (copy), u15 (copy), u16 (copy)
    local v45 = type(u5.Audio) == "table" and u5.Audio or {};
    local v46 = type(v45.BandTracks) ~= "table" and {} or v45.BandTracks;
    local v47 = {};

    for i, v in u15 do
        local v48 = v46[i];

        if type(v) == "table" and not u16[i] then
            local table_clone_ret = table.clone(v);
            local v49;

            if type(v48) == "table" then
                v49 = i;

                for i2, v2 in v48 do
                    if table_clone_ret[i2] == nil or type(v2) == type(table_clone_ret[i2]) then
                        table_clone_ret[i2] = v2;
                    end;
                end;
            else
                v49 = i;
            end;

            v47[v49] = table_clone_ret;
        else
            if v48 == nil or type(v48) ~= type(v) then
                v48 = v;
            end;

            v47[i] = v48;
        end;
    end;

    local v50;

    if type(v46.FillLevel) == "number" then
        v50 = v46.FillLevel;
    else
        v50 = (v45.OwnFillVolume or 0.6) ^ 1.5;
    end;

    v47.FillLevel = v50;

    return v47;
end;

local function conf() -- Line: 330
    -- upvalues: u18 (copy), readConfig (copy)
    u18.C = u18.C or readConfig();

    return u18.C;
end;

local function rowOf(p51) -- Line: 336
    -- upvalues: u21 (ref), u18 (copy), u7 (copy), u20 (ref), u10 (copy)
    if u21 then
        return u21.Songs[p51];
    end;

    if p51 == nil then
        return nil;
    end;

    local v52 = u18.Rows[p51];

    if v52 == nil then
        v52 = u7.Unpack(u20 or u10, p51) or false;
        u18.Rows[p51] = v52;
    end;

    return v52 or nil;
end;

local function bookVersion() -- Line: 350
    -- upvalues: u21 (ref), u20 (ref), u10 (copy)
    if u21 then
        return u21.Version;
    end;

    return (u20 or u10).Version;
end;

local function uploaded(p53, p54, p55) -- Line: 355
    -- upvalues: u11 (copy)
    for _, v in p55 and p55.Files or {} do
        if u11.AssetOf(p53, p54, v) then
            return true;
        end;
    end;

    return false;
end;

local function fileIn(p56) -- Line: 365
    local v57;

    if p56.ReadyS == nil then
        v57 = false;
    else
        v57 = p56.Player.IsReady == true;
    end;

    return v57;
end;

local function busyNow() -- Line: 369
    -- upvalues: u18 (copy)
    if type(u18.Busy) ~= "function" then
        return false;
    end;

    local success, result = pcall(u18.Busy);

    if success then
        success = result == true;
    end;

    return success;
end;

local function dirty() -- Line: 377
    -- upvalues: u18 (copy)
    u18.Dirty = true;
end;

local function fireSignal() -- Line: 381
    -- upvalues: u12 (copy)
    pcall(u12.Changed.Fire, u12.Changed);
end;

local function fireNow() -- Line: 385
    -- upvalues: u18 (copy), u19 (ref), realEnv (copy), u12 (copy)
    u18.Dirty = false;
    local v58;

    if u19 or u18.Env then
        local v59;

        if u19 then
            v59 = u19;
        else
            u18.Env = u18.Env or realEnv();
            v59 = u18.Env;
        end;

        v58 = v59.Now();
    else
        v58 = os.clock();
    end;

    u18.FireAt = v58;
    pcall(u12.Changed.Fire, u12.Changed);
end;

local function deviceTag(p60) -- Line: 391
    -- upvalues: read (copy)
    local v61 = read(p60.AE.DeviceTag);

    return type(v61) ~= "string" and "?" or v61;
end;

local function title(p62, p63) -- Line: 396
    -- upvalues: read (copy)
    local v64 = read(p62.Title, p63);

    if type(v64) == "string" and v64 ~= "" then
        return v64;
    end;

    return tostring(p63);
end;

local function modeNow(p65, p66) -- Line: 402
    -- upvalues: u18 (copy), u7 (copy), read (copy)
    if u18.Tones == "mixed" then
        return "Off";
    end;

    if p65.Studio then
        local v67 = p65.Attr and p65.Attr(p66.ModeAttribute);

        if type(v67) == "string" and u7.Modes[v67] then
            return v67;
        end;
    end;

    if u18.Picked then
        return u18.Picked;
    end;

    if u18.DefaultMode == nil then
        local v68 = read(p65.AE.DeviceTag);
        local v69 = type(v68) ~= "string" and "?" or v68;

        if v69 ~= "?" then
            u18.DefaultMode = u7.DefaultMode(p65.PlaceId, p66.Places, v69, p66.Default);
            u18.Dirty = true;
        end;
    end;

    return u18.DefaultMode or "Off";
end;

local function engineNode(p70, p71) -- Line: 425
    local success, result = pcall(p70.Root);

    return success and (result and result:FindFirstChild(p71)) or nil;
end;

local function block() -- Line: 432
    -- upvalues: u8 (copy), u18 (copy)
    local v72 = u8.BlockOf(u18.Steps);

    if v72 and v72 <= 1.5 * u8.Block then
        return v72;
    end;

    return u8.Block;
end;

local function haltFile(p73, p74, p75) -- Line: 439
    local Player = p74.F.Player;

    if p74.PlayId ~= nil and (p75 == nil or (p73.PlayAt == nil or p75 < p73.PlayAt + 0.1)) then
        pcall(Player.Cancel, Player, p74.PlayId);
    end;

    pcall(Player.Stop, Player);
end;

local function chairInst(p76, p77) -- Line: 448
    if p77 then
        p77 = p77.Instrument;
    end;

    local success, result = pcall(p76.Instruments.Get, p77);

    if success then
        if type(result) == "table" then
            success = result.Kit == true;
        else
            success = false;
        end;
    end;

    return p77, success;
end;

local function offsetMedian(p78, p79) -- Line: 454
    -- upvalues: u18 (copy), u7 (copy)
    local v80 = p78.Now();
    local v81 = {};

    for _, v in u18.Offsets do
        if v80 - v[1] <= p79 then
            table.insert(v81, v[2]);
        end;
    end;

    return u7.Median(v81);
end;

local function condBeat(p82, p83, p84) -- Line: 466
    local Clock = p82.Clock;

    return (p84 - (Clock.MixerOffset or 0) + (Clock.Lead or 0) - p83.StartTime) / p83.Plan.SecPerBeat;
end;

local function smooth(p85, p86, p87, p88) -- Line: 471
    -- upvalues: u7 (copy)
    if p85.To == nil then
        p85.From = p86 or 0;
        p85.To = p86 or 0;
        p85.T0 = p87;
        p85.T1 = p87;
    elseif p86 ~= nil and math.abs(p86 - p85.To) > 1e-6 then
        p85.From = u7.Ramp(p87, p85.T0, p85.T1, p85.From, p85.To);
        p85.To = p86;
        p85.T0 = p87;
        p85.T1 = p87 + p88;
    end;

    return u7.Ramp(p87, p85.T0, p85.T1, p85.From, p85.To);
end;

local function setVolume(p89, p90) -- Line: 481
    if p89 and math.abs((p89.Volume or 0) - p90) > 0.0001 then
        p89.Volume = p90;
    end;
end;

local function fileOf(p91, p92) -- Line: 487
    if p92 then
        p92 = p91.Files[p92.File];
    end;

    return p92;
end;

local function filePlays(p93, p94) -- Line: 491
    if p94 then
        p94 = p93.Files[p94.File];
    end;

    local v95;

    if p94 == nil then
        v95 = false;
    else
        v95 = p94.State == "Playing";
    end;

    return v95;
end;

local function channelPlays(p96, p97) -- Line: 498
    local v98;

    if p97 then
        v98 = p96.Files[p97.File];
    else
        v98 = p97;
    end;

    local v99;

    if v98 == nil then
        v99 = false;
    elseif v98.State == "Playing" then
        v99 = true;
    elseif v98.State == "Fallen" or v98.State == "Stopped" then
        v99 = p97.Members ~= nil and true or p97.PlaysOn == true;
    else
        v99 = false;
    end;

    return v99;
end;

local function changed(p100) -- Line: 508
    p100.Gen = p100.Gen + 1;
end;

local function closedList(p101, p102, p103) -- Line: 514
    local v104 = p103 and "OwnList" or "BandList";
    local v105;

    if p103 then
        v105 = p101.Own;
    else
        v105 = nil;
    end;

    local Intervals = p102.Intervals;
    local v106 = v105 and #v105.Closed or 0;
    local v107 = p102[v104];

    if v107 and (v107.Gen == p101.Gen and (v107.Iv == Intervals and (v107.N == #Intervals and v107.NO == v106))) then
        return v107.List;
    end;

    local v108 = { p101.PreClose, p101.EndClose };
    local v109;

    if v105 and v105.CoverFrom then
        v109 = v105.CoverFrom;
    else
        v109 = p102.CoverFrom;
    end;

    if v109 > (-1 / 0) then
        table.insert(v108, {
            A = (-1 / 0),
            B = v109
        });
    end;

    local v110 = p101.Files[p102.File];
    local FadeX = p102.FadeX;

    if FadeX == nil and p102.Members then
        if p102.LiveFrom < (1 / 0) then
            FadeX = p102.LiveFrom;
        else
            FadeX = nil;
        end;
    elseif FadeX == nil and (v110 and v110.FadeX) then
        if v105 and v105.KeepTo then
            FadeX = math.max(v110.FadeX, v105.KeepTo);
        else
            FadeX = v110.FadeX;
        end;
    end;

    if FadeX then
        table.insert(v108, {
            B = (1 / 0),
            A = FadeX
        });
    end;

    if p101.EndX then
        table.insert(v108, {
            B = (1 / 0),
            A = p101.EndX
        });
    end;

    if p102.CloseX then
        table.insert(v108, {
            B = (1 / 0),
            A = p102.CloseX
        });
    end;

    for _, v in Intervals do
        table.insert(v108, v);
    end;

    if v105 then
        for _, v in v105.Closed do
            if v.B > p101.XNow - 2 / p101.Spb then
                table.insert(v108, v);
            end;
        end;

        if v105.CloseX then
            table.insert(v108, {
                B = (1 / 0),
                A = v105.CloseX
            });
        end;
    end;

    p102[v104] = {
        Gen = p101.Gen,
        Iv = Intervals,
        N = #Intervals,
        NO = v106,
        List = v108
    };

    return v108;
end;

local function ownList(p111, p112) -- Line: 563
    -- upvalues: closedList (copy)
    local Own = p111.Own;
    local v113 = closedList(p111, p111.Chairs[p111.OwnChair], true);

    if not (p112 and Own.Open) then
        return v113;
    end;

    local v114 = {};

    for _, v in v113 do
        if v ~= Own.Open then
            table.insert(v114, v);
        end;
    end;

    return v114;
end;

local function heardFromTrack(p115, p116) -- Line: 580
    -- upvalues: u7 (copy), closedList (copy)
    local Own = p115.Own;
    local v117;

    if Own then
        v117 = Own.GroupB[p116];
    else
        v117 = Own;
    end;

    if v117 == nil or (Own.Permanent or p115.Quiet) then
        return false;
    end;

    local v118 = p115.Chairs[p115.OwnChair];
    local v119;

    if v118 then
        v119 = p115.Files[v118.File];
    else
        v119 = v118;
    end;

    local v120;

    if v119 == nil then
        v120 = false;
    elseif v119.State == "Playing" then
        v120 = true;
    elseif v119.State == "Fallen" or v119.State == "Stopped" then
        v120 = v118.Members ~= nil and true or v118.PlaysOn == true;
    else
        v120 = false;
    end;

    if not v120 then
        return false;
    end;

    local math_min_ret = math.min(Own.GroupEnd[p116] or v117, v117 + p115.GB);
    local _ = p115.Own;

    return u7.GateMin(closedList(p115, p115.Chairs[p115.OwnChair], true), v117, math_min_ret, p115.GB, p115.RB) >= 0.999;
end;

local function floorOf(p121, p122, p123) -- Line: 596
    local Own = p121.Own;

    if not (Own and (not Own.Permanent and p122 == p121.OwnChair)) then
        return p123;
    end;

    local math_max_ret = math.max(p123, Own.AskedTo + 1e-6);
    local v124 = (p121.C.Guard + p121.C.Ramp) / p121.Spb;

    for i = Own.First, #Own.Spans do
        local v125 = Own.Spans[i];
        local v126;

        if v125.Lost or math_max_ret >= v125.End + v124 then
            v126 = i;
        else
            math_max_ret = v125.End + v124;
            v126 = i;
        end;
    end;

    return math_max_ret;
end;

local function clearOf(p127) -- Line: 614
    return p127.GB + p127.RB + (p127.C.HeardMin + (p127.Early * p127.Spb > 0.02 and 0.065 or 0.02)) / p127.Spb;
end;

local function attacksOf(p128, p129) -- Line: 619
    -- upvalues: u17 (copy), u7 (copy)
    local v130;

    if p128.Early * p128.Spb > u17.Fast then
        v130 = u17.Slow;
    else
        v130 = u17.Fast;
    end;

    local v131 = p128.GB + p128.RB + (p128.C.HeardMin + v130) / p128.Spb;

    if p129.Attacks == nil or p129.Clear ~= v131 then
        p129.Attacks = u7.Attacks(p129.Events, v131);
        p129.Clear = v131;
    end;

    return p129.Attacks;
end;

local function snapFrom(p132, p133, p134, p135) -- Line: 632
    -- upvalues: u7 (copy), u17 (copy)
    local AttackAtOrAfter = u7.AttackAtOrAfter;
    local v136;

    if p132.Early * p132.Spb > u17.Fast then
        v136 = u17.Slow;
    else
        v136 = u17.Fast;
    end;

    local v137 = p132.GB + p132.RB + (p132.C.HeardMin + v136) / p132.Spb;

    if p133.Attacks == nil or p133.Clear ~= v137 then
        p133.Attacks = u7.Attacks(p133.Events, v137);
        p133.Clear = v137;
    end;

    local v138 = AttackAtOrAfter(p133.Attacks, p134, p134 + p135, 0.15 / p132.Spb);

    if p133.Members or v138 and v138 <= p134 + p135 then
        local RestAtOrAfter = u7.RestAtOrAfter;
        local Rests = p133.Rests;
        local v139;

        if v138 then
            v139 = math.max(p134 + p135, v138);
        else
            v139 = nil;
        end;

        return RestAtOrAfter(Rests, p134, v139) or (v138 or p134);
    end;

    local v140 = u7.OnsetAtOrAfter(p133.Events, p134);
    local v141;

    if v140 then
        v141 = p134 + p135;
    else
        v141 = nil;
    end;

    return u7.RestAtOrAfter(p133.Rests, p134, v141) or (v140 or p134);
end;

local function joinFrom(p142, p143, p144, p145) -- Line: 644
    -- upvalues: u7 (copy), u17 (copy)
    local v146 = u7.RestAtOrAfter(p143.Rests, p144) or (1 / 0);
    local v147 = 0.15 / p142.Spb;

    if v146 <= p144 + p145 then
        return v146;
    end;

    local AttackAtOrAfter = u7.AttackAtOrAfter;
    local v148;

    if p142.Early * p142.Spb > u17.Fast then
        v148 = u17.Slow;
    else
        v148 = u17.Fast;
    end;

    local v149 = p142.GB + p142.RB + (p142.C.HeardMin + v148) / p142.Spb;

    if p143.Attacks == nil or p143.Clear ~= v149 then
        p143.Attacks = u7.Attacks(p143.Events, v149);
        p143.Clear = v149;
    end;

    local v150, v151 = AttackAtOrAfter(p143.Attacks, p144, (1 / 0), v147);

    if v150 and v151 <= v147 then
        return math.min(v150, v146);
    end;

    return v146;
end;

local function liveWhy(p152, p153) -- Line: 657
    -- upvalues: u7 (copy)
    if p152.Sec then
        return (p153.solo == true or not (p152.Keys and p152.Keys[u7.Key(p153)])) and "solo" or nil;
    end;

    for _, v in p152.Intervals do
        if p153.b >= v.A and p153.b < v.B then
            return v.Why or "solo";
        end;

        if v.Late and (p153.b < v.A and p153.b >= v.A - v.Late) then
            if not p152.Keys then
                local _, v154 = u7.FileEvents(p152.Events, nil);
                p152.Keys = v154;
            end;

            return not p152.Keys[u7.Key(p153)] and "solo" or nil;
        end;
    end;

    return nil;
end;

local function covers(p155, p156, p157) -- Line: 677
    -- upvalues: u7 (copy), liveWhy (copy)
    if p155.State ~= "Playing" or type(p157) ~= "table" then
        return false;
    end;

    local v158 = p155.Chairs[p156];

    if not v158 or p156 == p155.OwnNow then
        return false;
    end;

    if v158.Skip and v158.Skip[p157] then
        v158.Skip[p157] = nil;

        return true;
    end;

    local b = p157.b;

    if not u7.Finite(b) then
        return false;
    end;

    local v159 = v158.Sec or v158;
    local v160;

    if v158.OwnTo and b < v158.OwnTo then
        v160 = nil;
    elseif v159.Covered then
        if p155.Through then
            v160 = "walls";
        else
            local v161;

            if v159 then
                v161 = p155.Files[v159.File];
            else
                v161 = v159;
            end;

            local v162;

            if v161 == nil then
                v162 = false;
            elseif v161.State == "Playing" then
                v162 = true;
            elseif v161.State == "Fallen" or v161.State == "Stopped" then
                v162 = v159.Members ~= nil and true or v159.PlaysOn == true;
            else
                v162 = false;
            end;

            if v162 and v159.LiveFrom > b then
                v160 = b < v159.CoverFrom and "entries" or liveWhy(v158, p157);
            else
                v160 = v159.LiveWhy or "fallback";
            end;
        end;
    else
        v160 = "chair";
    end;

    if not v160 then
        v158.Set[p157] = true;
        p155.Covered = p155.Covered + 1;

        return true;
    end;

    p155.LiveBy[v160] = (p155.LiveBy[v160] or 0) + 1;
    p155.Live = p155.Live + 1;
    v158.Set[p157] = false;

    return false;
end;

local function ownEdge(p163, p164, p165) -- Line: 722
    -- upvalues: u7 (copy)
    local Rests = p163.Chairs[p163.OwnChair].Rests;
    local v166 = u7.RestAfterUpTo(Rests, p164, p165);

    if v166 then
        return u7.RestStart(Rests, v166, p164 + 1e-6);
    end;

    return p165;
end;

local function ownClose(p167, p168, p169, p170) -- Line: 730
    local Own = p167.Own;
    local v171 = {
        A = p168,
        B = p169 or (1 / 0),
        Kind = p170
    };
    table.insert(Own.Closed, v171);
    p167.Gen = p167.Gen + 1;

    if p169 == nil then
        Own.Open = v171;
    end;

    for _, v in Own.Spans do
        if p168 <= v.B0 and v.B0 < (p169 or (1 / 0)) then
            Own.LastCut = math.max(Own.LastCut, v.B0);

            if v.Kind == "Fill" and not v.Lost then
                v.Lost = true;
                local Count = Own.Count;
                Count.Lost = Count.Lost + 1;
            end;
        end;
    end;

    return v171;
end;

local function ownEndOpen(p172, p173) -- Line: 750
    -- upvalues: u7 (copy)
    local Own = p172.Own;
    local Open = Own.Open;

    if not Open then
        return;
    end;

    Own.Open = nil;
    p172.Gen = p172.Gen + 1;
    local math_max_ret = math.max(Own.LastCut, Open.A);
    local Rests = p172.Chairs[p172.OwnChair].Rests;
    local v174 = u7.RestAfterUpTo(Rests, math_max_ret, p173);

    if v174 then
        p173 = u7.RestStart(Rests, v174, math_max_ret + 1e-6);
    end;

    if p173 - Open.A >= 0.001 then
        Open.B = p173;

        return;
    end;

    local table_find_ret = table.find(Own.Closed, Open);

    if table_find_ret then
        table.remove(Own.Closed, table_find_ret);
    end;
end;

local function ownNext(p175, p176, p177) -- Line: 771
    local v178 = nil;

    for i = #p175.Groups, 1, -1 do
        local v179 = p175.Groups[i];

        if v179.G <= p176 then
            break;
        end;

        v178 = v179.B;
        local _ = i;
    end;

    for i = #p175.Spans, 1, -1 do
        local v180 = p175.Spans[i];

        if v180.B0 <= p177 then
            return v178;
        end;

        local v181;

        if v180.Kind == "Fill" and not (v180.Lost or v178 ~= nil and v180.B0 >= v178) then
            v178 = v180.B0;
            v181 = i;
        else
            v181 = i;
        end;
    end;

    return v178;
end;

local function ownCloseAt(p182, p183) -- Line: 795
    local Own = p182.Own;
    local v184 = p182.ANext or p182.ANow;
    local v185 = v184;

    for i = Own.First, #Own.Spans do
        local v186 = Own.Spans[i];
        local v187;

        if v184 < v186.End and not v186.Lost then
            local v188;

            if v186.G > 0 then
                v188 = v186.G < p183;
            else
                v188 = v186.B0 <= v185;
            end;

            if v188 then
                v184 = v186.End;
                v187 = i;
            else
                v187 = i;
            end;
        else
            v187 = i;
        end;
    end;

    return v184, v185;
end;

local function ownCloseNow(p189, p190) -- Line: 810
    -- upvalues: ownCloseAt (copy), ownNext (copy), u7 (copy), ownClose (copy)
    local Own = p189.Own;
    local v191, v192 = ownCloseAt(p189, p190);

    for i = Own.First, #Own.Spans do
        local v193;

        if Own.Spans[i].G == p190 then
            Own.Spans[i].Lost = true;
            v193 = i;
        else
            v193 = i;
        end;
    end;

    local math_max_ret = math.max(v191, Own.GroupLast[p190] or (-1 / 0));
    local v194 = ownNext(Own, p190, (math.max(v192, Own.GroupLast[p190] or (-1 / 0))));

    if v194 then
        local Rests = p189.Chairs[p189.OwnChair].Rests;
        local v195 = u7.RestAfterUpTo(Rests, math_max_ret, v194);

        if v195 then
            v194 = u7.RestStart(Rests, v195, math_max_ret + 1e-6);
        end;

        if v194 - v191 > p189.GB + p189.RB then
            ownClose(p189, v191, v194, "Miss");
        end;
    else
        if not Own.Open then
            ownClose(p189, v191, nil, "Miss");

            return;
        end;

        if v191 < Own.Open.A then
            Own.Open.A = v191;
            p189.Gen = p189.Gen + 1;
        end;
    end;
end;

local function ownShut(p196, p197, p198, p199, p200) -- Line: 836
    -- upvalues: u7 (copy), closedList (copy), ownClose (copy)
    local Own = p196.Own;
    local math_max_ret = math.max(Own.LastCut, p198);
    local math_max_ret2 = math.max(Own.HeldTo, p199);
    Own.LastCut = math_max_ret;
    Own.LastLive = p198;
    Own.HeldTo = math_max_ret2;
    local _ = p196.Own;

    if u7.ShutOver(closedList(p196, p196.Chairs[p196.OwnChair], true), p197, p198 + p196.C.HeardMin / p196.Spb, p196.GB, p196.RB) then
        return;
    end;

    local v201 = p200 or Own.LastTrack;
    local Rests = p196.Chairs[p196.OwnChair].Rests;
    local v202 = u7.RestAfterUpTo(Rests, v201, p197);

    if v202 then
        p197 = u7.RestStart(Rests, v202, v201 + 1e-6);
    end;

    if p200 then
        p197 = math.max(p197, p200);
    end;

    if not Own.Open then
        ownClose(p196, p197, nil, "Live");

        return;
    end;

    Own.Open.A = math.min(Own.Open.A, p197);
    p196.Gen = p196.Gen + 1;
end;

local function ownSounds(p203, p204, p205) -- Line: 854
    -- upvalues: u7 (copy), liveWhy (copy)
    local Cond = p203.Cond;
    local v206 = p203.Chairs[p203.OwnChair];
    local v207 = (p204 <= 0 or not (Cond.GroupEvents and Cond.GroupEvents[p204])) and { p205 } or Cond.GroupEvents[p204];
    local b = v207[1].b;
    local v208 = b;
    local v209 = v208;
    local v210 = v209;
    local v211 = v208;
    v208 = v210;
    v211 = v209;
    v209 = v208;
    v211 = v210;
    local v212 = false;

    for _, v in v207 do
        if u7.Finite(v.b) then
            b = math.max(b, v.b);
        end;

        local v213 = not u7.Finite(v.d) and 0 or v.d;
        v209 = math.max(v209, b + v213);
        local v214 = u7.Sounding(v, p203.Spb, v206.Kit, p203.C.Rest) or v208;
        v210 = math.max(v210, v214);

        if not v212 then
            v212 = u7.Finite(v.b) and liveWhy(v206, v) ~= nil;
        end;
    end;

    return v207, b, v209, v210, v212;
end;

local function trackOwn(p215, p216, p217) -- Line: 870
    -- upvalues: u7 (copy), ownSounds (copy), ownList (copy), u17 (copy), ownShut (copy), ownEndOpen (copy)
    local Own = p215.Own;

    if not (Own and (p215.State == "Playing" and (type(p217) == "table" and u7.Finite(p217.b)))) then
        return false;
    end;

    if p216 > 0 and Own.Decided[p216] ~= nil then
        return Own.Decided[p216] == "Track";
    end;

    local OwnChair = p215.OwnChair;
    local v218 = p215.Chairs[OwnChair];
    local Cond = p215.Cond;
    local b = p217.b;
    local Spb = p215.Spb;
    local C = p215.C;
    local v219;

    if p216 > 0 and Cond.Chart then
        v219 = Cond.Chart.Notes[p216] or nil;
    else
        v219 = nil;
    end;

    local v220, v221, v222, v223, v224 = ownSounds(p215, p216, p217);
    Own.AskedTo = math.max(Own.AskedTo, v221);
    local v225;

    if Cond.Beat == nil then
        v225 = false;
    else
        v225 = Cond.Beat.On == true;
    end;

    local v226 = true;
    local GateMin = u7.GateMin;
    local v227 = ownList(p215, p216 > 0);
    local v228;

    if p216 > 0 then
        v228 = v223;
    else
        v228 = math.min(v223, b + C.HeardMin / Spb);
    end;

    if GateMin(v227, b, v228, p215.GB, p215.RB) >= 0.999 then
        if Own.Open == nil then
            v226 = false;
        else
            v226 = true;
            local v229;

            if p215.Early * p215.Spb > u17.Fast then
                v229 = u17.Slow;
            else
                v229 = u17.Fast;
            end;

            if b - Own.LastLive >= p215.GB + p215.RB + (p215.C.HeardMin + v229) / p215.Spb then
                v226 = Own.HeldTo - b > 0.15 / Spb;
            end;
        end;
    end;

    local OwnDecision = u7.OwnDecision;
    local v230 = {
        Playing = true,
        Open = false,
        Group = p216
    };
    local v231;

    if v218 then
        v231 = p215.Files[v218.File];
    else
        v231 = v218;
    end;

    local v232;

    if v231 == nil then
        v232 = false;
    elseif v231.State == "Playing" then
        v232 = true;
    elseif v231.State == "Fallen" or v231.State == "Stopped" then
        v232 = v218.Members ~= nil and true or v218.PlaysOn == true;
    else
        v232 = false;
    end;

    v230.FilePlays = v232;
    v230.Closed = Own.Permanent;
    v230.InLive = v224;
    v230.BeforeCover = b < v218.CoverFrom and true or v218.LiveFrom <= b;
    v230.BeatOn = v225;
    local v233;

    if v219 == nil then
        v233 = false;
    else
        v233 = v219.Expr ~= nil;
    end;

    v230.Expr = v233;
    v230.Shut = v226;
    local v234 = OwnDecision(v230);

    if p216 > 0 then
        Own.Decided[p216] = v234;
    end;

    if v234 ~= "Track" then
        ownShut(p215, b, v221, v222);

        return false;
    end;

    Own.LastTrack = math.max(Own.LastTrack, v221);

    if p216 == 0 then
        local v235 = Cond:InSilent(OwnChair, b) and "Band" or "Own";
        table.insert(Own.Spans, {
            G = 0,
            Kind = "Fill",
            B0 = b,
            End = v223,
            Route = v235
        });
        local Count = Own.Count;
        Count.Fill = Count.Fill + 1;

        return true;
    end;

    ownEndOpen(p215, b);

    for _, v in v220 do
        local Spans = Own.Spans;
        local v236 = {
            Route = "Own",
            Kind = "Chart",
            G = p216,
            B0 = v.b,
            End = u7.Sounding(v, Spb, v218.Kit, C.Rest)
        };
        table.insert(Spans, v236);
    end;

    local Groups = Own.Groups;
    local v237 = {
        G = p216,
        B = b
    };
    local v238;

    if v219 then
        v238 = p215.MixerAtSong(v219.T);
    else
        v238 = p215.MixerOfBeat(b);
    end;

    v237.T = v238;
    table.insert(Groups, v237);
    local GroupEnd = Own.GroupEnd;
    local GroupLast = Own.GroupLast;
    Own.GroupB[p216] = b;
    GroupEnd[p216] = v223;
    GroupLast[p216] = v221;
    local Count = Own.Count;
    Count.Chart = Count.Chart + 1;

    return true;
end;

local function trackHeard(p239, p240) -- Line: 922
    -- upvalues: heardFromTrack (copy)
    local Own = p239.Own;

    if Own and (p239.State == "Playing" and Own.Decided[p240] == "Track") then
        return heardFromTrack(p239, p240);
    end;

    return false;
end;

local function ownMissed(p241, p242) -- Line: 931
    -- upvalues: ownCloseNow (copy)
    local Own = p241.Own;
    local Count = Own.Count;
    Count.Closed = Count.Closed + 1;
    Own.LastCut = math.max(Own.LastCut, Own.GroupLast[p242] or (-1 / 0));
    ownCloseNow(p241, p242);
end;

local function otherFinger(p243, p244, p245) -- Line: 941
    -- upvalues: ownCloseAt (copy), heardFromTrack (copy)
    local Cond = p243.Cond;

    if not (Cond.ChordFirst[p244] and (p245 > p243.XNow and (ownCloseAt(p243, p244) - p243.GB > p245 and heardFromTrack(p243, p244)))) then
        return nil;
    end;

    local v246 = Cond.Chart and Cond.Chart.Windows;
    local v247;

    if type(v246) == "table" then
        v247 = v246[#v246] and v246[#v246].Window;
    else
        v247 = false;
    end;

    return p245 + ((type(v247) ~= "number" and 0.25 or v247) + (Cond.LiveDelay or 0) + 0.05) / p243.Spb;
end;

local function trackMiss(p248, p249, p250) -- Line: 951
    -- upvalues: u7 (copy), heardFromTrack (copy), otherFinger (copy), ownCloseNow (copy)
    local Own = p248.Own;

    if not (Own and (p248.State == "Playing" and Own.Decided[p249] == "Track")) then
        return "Gone";
    end;

    local v251 = Own.GroupB[p249];
    local Cond = p248.Cond;
    local v252;

    if Cond.Beat == nil then
        v252 = false;
    else
        v252 = Cond.Beat.On == true;
    end;

    local v253 = u7.MissPolicy(p248.OwnChair, p248.C.HornMiss, p248.C.RhythmChairs, v252);
    local v254;

    if v251 == nil or v251 > p248.XNow and v253 ~= "Keep" then
        v254 = false;
    else
        v254 = heardFromTrack(p248, p249);
    end;

    if v253 == "Close" then
        local v255;

        if p250 and v251 then
            v255 = otherFinger(p248, p249, v251);
        else
            v255 = nil;
        end;

        if v255 then
            Own.Wait[p249] = v255;

            return "Heard";
        end;

        local Own2 = p248.Own;
        local Count = Own2.Count;
        Count.Closed = Count.Closed + 1;
        Own2.LastCut = math.max(Own2.LastCut, Own2.GroupLast[p249] or (-1 / 0));
        ownCloseNow(p248, p249);

        if not v254 then
            if v251 == nil or p248.XNow >= v251 then
                v254 = false;
            else
                v254 = heardFromTrack(p248, p249);
            end;
        end;
    else
        local Count = Own.Count;
        Count.Kept = Count.Kept + 1;
    end;

    return v254 and "Heard" or "Gone";
end;

local function trackLetGo(p256, p257) -- Line: 977
    -- upvalues: ownCloseNow (copy)
    local Own = p256.Own;

    if not (Own and (p256.State == "Playing" and Own.Decided[p257] == "Track")) then
        return;
    end;

    local Count = Own.Count;
    Count.LetGo = Count.LetGo + 1;
    Own.LastCut = math.max(Own.LastCut, Own.GroupLast[p257] or (-1 / 0));
    ownCloseNow(p256, p257);
end;

local function makeHooks(u258) -- Line: 988
    -- upvalues: covers (copy), trackOwn (copy), trackMiss (copy), heardFromTrack (copy), ownCloseNow (copy)
    local function guard(u259, u260, u261) -- Line: 989
        -- upvalues: u258 (copy)
        return function(...) -- Line: 990
            -- upvalues: u260 (copy), u258 (ref), u259 (copy), u261 (copy)
            local success, result = pcall(u260, u258, ...);

            if success then
                return result;
            end;

            local HookError = u258.HookError;

            if not HookError then
                local v262 = u259 .. ": " .. tostring(result);
                HookError = string.gsub(tostring(v262), "Players%.[%w_]+", "Players.Player");
            end;

            u258.HookError = HookError;

            return u261;
        end;
    end;

    local v263 = {};

    local function u267(p264, p265, p266) -- Line: 1000
        -- upvalues: covers (ref)
        return covers(p264, p265, p266);
    end;

    local u268 = "Cover";
    local u269 = false;

    function v263.Cover(...) -- Line: 990
        -- upvalues: u267 (copy), u258 (copy), u268 (copy), u269 (copy)
        local success, result = pcall(u267, u258, ...);

        if success then
            return result;
        end;

        local HookError = u258.HookError;

        if not HookError then
            local v270 = u268 .. ": " .. tostring(result);
            HookError = string.gsub(tostring(v270), "Players%.[%w_]+", "Players.Player");
        end;

        u258.HookError = HookError;

        return u269;
    end;

    local function u274(p271, p272, p273) -- Line: 1003
        -- upvalues: trackOwn (ref)
        return trackOwn(p271, p272, p273);
    end;

    local u275 = "TrackOwn";
    local u276 = false;

    function v263.TrackOwn(...) -- Line: 990
        -- upvalues: u274 (copy), u258 (copy), u275 (copy), u276 (copy)
        local success, result = pcall(u274, u258, ...);

        if success then
            return result;
        end;

        local HookError = u258.HookError;

        if not HookError then
            local v277 = u275 .. ": " .. tostring(result);
            HookError = string.gsub(tostring(v277), "Players%.[%w_]+", "Players.Player");
        end;

        u258.HookError = HookError;

        return u276;
    end;

    local function u281(p278, p279, p280) -- Line: 1006
        -- upvalues: trackMiss (ref)
        return trackMiss(p278, p279, p280);
    end;

    local u282 = "TrackMiss";
    local u283 = "Gone";

    function v263.TrackMiss(...) -- Line: 990
        -- upvalues: u281 (copy), u258 (copy), u282 (copy), u283 (copy)
        local success, result = pcall(u281, u258, ...);

        if success then
            return result;
        end;

        local HookError = u258.HookError;

        if not HookError then
            local v284 = u282 .. ": " .. tostring(result);
            HookError = string.gsub(tostring(v284), "Players%.[%w_]+", "Players.Player");
        end;

        u258.HookError = HookError;

        return u283;
    end;

    local function u287(p285, p286) -- Line: 1009
        -- upvalues: heardFromTrack (ref)
        local Own = p285.Own;

        if Own and (p285.State == "Playing" and Own.Decided[p286] == "Track") then
            return heardFromTrack(p285, p286);
        end;

        return false;
    end;

    local u288 = "TrackHeard";
    local u289 = false;

    function v263.TrackHeard(...) -- Line: 990
        -- upvalues: u287 (copy), u258 (copy), u288 (copy), u289 (copy)
        local success, result = pcall(u287, u258, ...);

        if success then
            return result;
        end;

        local HookError = u258.HookError;

        if not HookError then
            local v290 = u288 .. ": " .. tostring(result);
            HookError = string.gsub(tostring(v290), "Players%.[%w_]+", "Players.Player");
        end;

        u258.HookError = HookError;

        return u289;
    end;

    local function u293(p291, p292) -- Line: 1012
        -- upvalues: ownCloseNow (ref)
        local Own = p291.Own;

        if Own and p291.State == "Playing" then
            if Own.Decided[p292] ~= "Track" then
                return;
            end;

            local Count = Own.Count;
            Count.LetGo = Count.LetGo + 1;
            Own.LastCut = math.max(Own.LastCut, Own.GroupLast[p292] or (-1 / 0));
            ownCloseNow(p291, p292);
        end;
    end;

    local u294 = "TrackLetGo";
    local u295 = nil;

    function v263.TrackLetGo(...) -- Line: 990
        -- upvalues: u293 (copy), u258 (copy), u294 (copy), u295 (copy)
        local success, result = pcall(u293, u258, ...);

        if success then
            return result;
        end;

        local HookError = u258.HookError;

        if not HookError then
            local v296 = u294 .. ": " .. tostring(result);
            HookError = string.gsub(tostring(v296), "Players%.[%w_]+", "Players.Player");
        end;

        u258.HookError = HookError;

        return u295;
    end;

    return v263;
end;

local function detach(p297, p298) -- Line: 1018
    -- upvalues: u13 (copy)
    if not p298 then
        return;
    end;

    for _, v in u13 do
        if p298[v] ~= nil and p298[v] == p297.Hooks[v] then
            p298[v] = nil;
        end;
    end;
end;

local function attach(p299, p300) -- Line: 1029
    -- upvalues: detach (copy), u13 (copy)
    if p299.Cond and p299.Cond ~= p300 then
        detach(p299, p299.Cond);
    end;

    p299.Cond = p300;
    p300.Cover = p299.Hooks.Cover;

    if p299.Own and not p299.Own.Permanent then
        for _, v in u13 do
            p300[v] = p299.Hooks[v];
        end;
    end;

    p299.Attached = true;
end;

local function floorBeat(p301, p302, p303) -- Line: 1044
    -- upvalues: read (copy)
    local v304 = read(p302.AE.BandLead);

    return p301.BeatOfMixer(p303 + (type(v304) ~= "number" and 0.3 or v304) + p301.C.FloorMargin);
end;

local function lookBeats(p305, p306) -- Line: 1049
    return p305.C.LookBars * (p306.Plan and p306.Plan.Meter or 4);
end;

local function castUpdate(p307, p308, p309, p310) -- Line: 1055
    -- upvalues: u17 (copy), floorOf (copy), u7 (copy), snapFrom (copy)
    local v311 = {
        PadBeats = p307.C.Pad / p307.Spb,
        LookBeats = p307.C.LookBars * (p309.Plan and (p309.Plan.Meter or 4) or 4)
    };
    local v312;

    if p307.Early * p307.Spb > u17.Fast then
        v312 = u17.Slow;
    else
        v312 = u17.Fast;
    end;

    v311.Need = p307.GB + p307.RB + (p307.C.HeardMin + v312) / p307.Spb;

    for i, v in p307.Chairs do
        if not v.Sec and v.Rests then
            local v313 = floorOf(p307, i, p310);
            local Onsets = v.Onsets;
            v311.Floor = v313;
            v311.Onsets = Onsets;
            local v314 = u7.CastWindows(p309.Plan, i, p308.Arranger, p308.SoloCast);
            local v315 = v;

            for _, v2 in v314 do
                if v2.S - v311.PadBeats < v313 and v313 < v2.E then
                    v311.Floor = snapFrom(p307, v315, v313, p307.C.LeadLook / p307.Spb);
                    break;
                end;
            end;

            local v316 = {};

            for _, v2 in v315.Intervals do
                if v2.A < v313 then
                    table.insert(v316, v2);
                end;
            end;

            if v315.LeadA then
                table.insert(v316, {
                    B = (1 / 0),
                    Why = "lead",
                    A = v315.LeadA,
                    RampA = v315.LeadRamp
                });
            end;

            for _, v2 in u7.LiveIntervals(v315.Rests, v314, v311) do
                table.insert(v316, v2);
            end;

            v315.Intervals = u7.Merge(v316);
        end;
    end;

    p307.Assign = p309.Plan.Assignments;
    p307.Gen = p307.Gen + 1;
end;

local function fault(p317, p318) -- Line: 1094
    p317.Fault = p317.Fault or p318;
end;

local function handBack(p319, p320, p321, u322) -- Line: 1101
    -- upvalues: liveWhy (copy), u7 (copy)
    local u323 = p319.Chairs[p320];
    local Cond = p319.Cond;
    local u324 = u323.Sec or u323;
    local v325 = Cond and Cond.Plan and Cond.Plan.Parts[p320];
    local v326 = Cond and Cond.Cursor and Cond.Cursor[p320];

    if p320 == p319.OwnNow or not (u324.Covered and (v325 and type(v326) == "number")) then
        return;
    end;

    local function had(p327) -- Line: 1110
        -- upvalues: u323 (copy), u324 (copy), u322 (copy), liveWhy (ref)
        local v328 = u323.Set[p327];

        if v328 == nil then
            if p327.b >= u324.CoverFrom and p327.b < u322 then
                v328 = liveWhy(u323, p327) == nil;
            else
                v328 = false;
            end;
        end;

        return v328;
    end;

    if Cond.Cover ~= p319.Hooks.Cover or p319.Closing then
        Cond.Cursor[p320] = u7.RewindIndex(v325.Events, v326, p321, had);

        return;
    end;

    local Cursor = Cond.Cursor;
    local v329, v330 = u7.HandBack(v325.Events, v326, p321, had);
    Cursor[p320] = v329;
    u323.Skip = v330;
end;

local function sectionBack(p331, p332, p333, p334, p335, p336) -- Line: 1128
    -- upvalues: snapFrom (copy), read (copy), handBack (copy)
    local math_max_ret = math.max(p335, p333.FadeX - p333.Behind);
    local LiveFrom = p334.LiveFrom;

    if LiveFrom <= math_max_ret then
        p333.StopX = math.max(p333.StopX or p333.FadeX, LiveFrom);

        return;
    end;

    if p336 ~= "silent" then
        local v337;

        if p336 then
            v337 = 0;
        else
            local M = p331.M;
            local v338 = read(p332.AE.BandLead);
            local v339 = p331.BeatOfMixer(M + (type(v338) ~= "number" and 0.3 or v338) + p331.C.FloorMargin) - math_max_ret;
            v337 = math.max(0, v339);
        end;

        local v340 = snapFrom(p331, p334, math_max_ret, v337);
        math_max_ret = math.min(LiveFrom, v340);
    end;

    for _, v in p334.Members do
        handBack(p331, v, math_max_ret, LiveFrom);
    end;

    local v341 = math_max_ret + p333.Behind;
    p334.LiveFrom = math_max_ret;
    p334.LiveWhy = "fallback";
    p334.FadeX = v341;
    p333.StopX = math.max(p333.StopX or p333.FadeX, p334.FadeX);
end;

local function fallbackFile(p342, p343, p344, p345, p346, p347) -- Line: 1151
    -- upvalues: handBack (copy), snapFrom (copy), floorOf (copy), u7 (copy), sectionBack (copy), u18 (copy)
    if p344.State ~= "Playing" then
        return;
    end;

    p342.Fault = p342.Fault or p347;
    p344.State = "Fallen";
    p344.Why = p345;
    p344.FadeX = p342.XTe + p342.GB + p342.RB;
    local Cond = p342.Cond;
    local XNow = p342.XNow;
    local v348;

    if Cond then
        local Clock = p343.Clock;
        v348 = (p342.M + p342.C.RewindLead - (Clock.MixerOffset or 0) + (Clock.Lead or 0) - Cond.StartTime) / Cond.Plan.SecPerBeat;
    else
        v348 = (1 / 0);
    end;

    p344.Off = not Cond and 0 or XNow - (p342.M - (p343.Clock.MixerOffset or 0) - Cond.StartTime) / p342.Spb;
    p344.Behind = math.min(p344.Off, 0);
    local Own = p342.Own;
    local v349 = Own and not Own.Permanent and p342.Chairs[p342.OwnChair].File == p344.I;
    local v350 = p346 or math.abs(p344.Off) * p342.Spb > 0.1;

    for i, v in p342.Chairs do
        if v.File == p344.I and not v.Sec then
            local LiveFrom = v.LiveFrom;
            v.SatLive = nil;

            if p346 or not (v.Covered and (LiveFrom > XNow and not (v349 and (v350 and i == p342.OwnChair)))) then
                v.LiveFrom = math.min(LiveFrom, XNow);
                handBack(p342, i, v348, LiveFrom);
            else
                local v351 = snapFrom(p342, v, floorOf(p342, i, (math.max(v348, p344.FadeX - p344.Behind))), p342.C.LeadLook / p342.Spb);
                local math_min_ret = math.min(LiveFrom, v351);
                local v352 = math_min_ret + p344.Behind;
                v.LiveFrom = math_min_ret;
                v.FadeX = v352;
                v.PlaysOn = true;
                handBack(p342, i, math_min_ret, LiveFrom);
                p344.StopX = math.max(p344.StopX or p344.FadeX, v.FadeX);
            end;
        end;
    end;

    if v349 and v350 then
        Own.Permanent = true;
        local v353 = Cond and Cond.Hit or {};
        local FadeX = p344.FadeX;
        local v354 = (-1 / 0);

        for i = Own.First, #Own.Spans do
            local v355 = Own.Spans[i];
            local v356;

            if v355.Kind ~= "Chart" or not (v353[v355.G] or Own.Wait[v355.G]) or (v355.Lost or v355.End <= p344.FadeX) then
                if v355.Kind == "Fill" and (v355.B0 >= p342.XTe and not v355.Lost) then
                    v355.Lost = true;
                    local Count = Own.Count;
                    Count.Lost = Count.Lost + 1;
                    v356 = i;
                else
                    v356 = i;
                end;
            else
                v354 = math.max(v354, v355.End + p342.GB + p342.RB);
                FadeX = math.max(FadeX, v355.B0);
                v356 = i;
            end;
        end;

        if v354 > (-1 / 0) then
            local v357 = u7.OnsetAtOrAfter(p342.Chairs[p342.OwnChair].Events, FadeX + 1e-6);
            local FadeX2 = p344.FadeX;

            if v357 then
                v354 = math.min(v354, v357);
            end;

            Own.KeepTo = math.max(FadeX2, v354);
            p344.StopX = math.max(p344.StopX or p344.FadeX, Own.KeepTo);
        end;
    end;

    for _, v in p342.Channels do
        if v.Members and (v.Covered and v.File == p344.I) then
            sectionBack(p342, p343, p344, v, v348, p346);
        end;
    end;

    p342.Gen = p342.Gen + 1;
    table.insert(p342.Fallbacks, string.format("%s at %.1f s: %s", p344.Name, p342.SongT or 0, p345));
    u18.Dirty = true;
end;

local function fallbackAll(p358, p359, p360, p361, p362) -- Line: 1216
    -- upvalues: fallbackFile (copy)
    for _, v in p358.Files do
        fallbackFile(p358, p359, v, p360, p361, p362);
    end;
end;

local function leadFrom(p363, p364) -- Line: 1224
    -- upvalues: u7 (copy)
    local v365 = u7.RestAtOrAfter(p363.Rests, p364, p364) == nil;
    p363.LeadA = p364;
    p363.LeadRamp = v365;
    table.insert(p363.Intervals, {
        B = (1 / 0),
        Why = "lead",
        A = p364,
        RampA = v365
    });
    p363.Intervals = u7.Merge(p363.Intervals);
end;

local function leadWords(p366, p367) -- Line: 1232
    p366.Handover = true;
    p366.Gen = p366.Gen + 1;
    table.insert(p366.Fallbacks, string.format("%s at %.1f s", p367, p366.SongT or 0));
    p366.LeadLine = #p366.Fallbacks;
end;

local function handover(p368, p369, p370, p371) -- Line: 1240
    -- upvalues: snapFrom (copy), floorOf (copy), leadFrom (copy)
    local v372 = p371 / p368.Spb - 2;

    for i, v in p368.Channels do
        if v.Rests then
            local v373;

            if v then
                v373 = p368.Files[v.File];
            else
                v373 = v;
            end;

            local v374;

            if v373 == nil then
                v374 = false;
            else
                v374 = v373.State == "Playing";
            end;

            if v374 then
                if v.Members then
                    local LiveFrom = v.LiveFrom;
                    local v375 = snapFrom(p368, v, p370, (math.max(0, v372 - p370)));
                    v.LiveFrom = math.min(LiveFrom, v375);
                    v.LiveWhy = "lead";
                else
                    local v376 = floorOf(p368, i, p370);
                    leadFrom(v, (snapFrom(p368, v, v376, (math.max(0, v372 - v376)))));
                end;
            end;
        end;
    end;

    p368.Handover = true;
    p368.Gen = p368.Gen + 1;
    table.insert(p368.Fallbacks, string.format("%s at %.1f s", "lead hand-over", p368.SongT or 0));
    p368.LeadLine = #p368.Fallbacks;
end;

local function handoverNow(p377, p378, p379) -- Line: 1259
    -- upvalues: snapFrom (copy), handBack (copy), floorOf (copy), leadFrom (copy)
    local Clock = p378.Clock;
    local v380 = (p377.M + p377.C.RewindLead - (Clock.MixerOffset or 0) + (Clock.Lead or 0) - p379.StartTime) / p379.Plan.SecPerBeat;
    local v381 = p377.C.LeadLook / p377.Spb;

    for i, v in p377.Channels do
        if v.Rests then
            local v382;

            if v then
                v382 = p377.Files[v.File];
            else
                v382 = v;
            end;

            local v383;

            if v382 == nil then
                v383 = false;
            else
                v383 = v382.State == "Playing";
            end;

            if v383 then
                local LiveFrom = v.LiveFrom;

                if v.Members then
                    local v384 = snapFrom(p377, v, v380, v381);
                    local math_min_ret = math.min(LiveFrom, v384);
                    local v385 = v;

                    for _, v2 in v.Members do
                        handBack(p377, v2, math_min_ret, LiveFrom);
                    end;

                    v385.LiveFrom = math_min_ret;
                    v385.LiveWhy = "lead";
                else
                    local v386 = snapFrom(p377, v, floorOf(p377, i, v380), v381);
                    handBack(p377, i, v386, LiveFrom);
                    leadFrom(v, v386);
                end;
            end;
        end;
    end;

    p377.Handover = true;
    p377.Gen = p377.Gen + 1;
    table.insert(p377.Fallbacks, string.format("%s at %.1f s", "lead hand-over at once", p377.SongT or 0));
    p377.LeadLine = #p377.Fallbacks;
end;

local function handedOver(p387) -- Line: 1285
    for _, v in p387.Channels do
        local v388;

        if v.Members then
            v388 = v.LiveFrom;
        else
            v388 = v.LeadA;
        end;

        if v388 and v.Covered then
            local v389;

            if v then
                v389 = p387.Files[v.File];
            else
                v389 = v;
            end;

            local v390;

            if v389 == nil then
                v390 = false;
            else
                v390 = v389.State == "Playing";
            end;

            if v390 and p387.XNow - 0.5 / p387.Spb < v388 then
                return false;
            end;
        end;
    end;

    return true;
end;

local function handoverEnd(p391, p392, p393, p394) -- Line: 1296
    -- upvalues: joinFrom (copy), floorOf (copy), castUpdate (copy)
    p391.Handover = false;
    local v395 = p391.C.LookBars * (p393.Plan and (p393.Plan.Meter or 4) or 4);

    for i, v in p391.Channels do
        if v.Rests then
            local v396;

            if v then
                v396 = p391.Files[v.File];
            else
                v396 = v;
            end;

            local v397;

            if v396 == nil then
                v397 = false;
            else
                v397 = v396.State == "Playing";
            end;

            if v397 then
                if v.LiveWhy == "lead" then
                    v.LiveFrom = (1 / 0);
                    v.LiveWhy = nil;
                end;

                v.LeadA = nil;
                v.LeadRamp = nil;
                local v398 = v;
                local v399 = {};

                for _, v2 in v.Intervals do
                    if v2.Why ~= "lead" then
                        table.insert(v399, v2);
                    end;
                end;

                v398.Intervals = v399;
                local CoverFrom = v398.CoverFrom;
                local v400 = joinFrom(p391, v398, floorOf(p391, i, p394), v395);
                v398.CoverFrom = math.max(CoverFrom, v400);
            end;
        end;
    end;

    castUpdate(p391, p392, p393, p394);

    if p391.LeadLine then
        local Fallbacks = p391.Fallbacks;
        local LeadLine = p391.LeadLine;
        Fallbacks[LeadLine] = Fallbacks[LeadLine] .. string.format(", the files back at %.1f s", p391.SongT or 0);
    end;
end;

local function leadStep(u401, p402, p403, p404, p405) -- Line: 1324
    -- upvalues: read (copy), u7 (copy), handedOver (copy), handoverEnd (copy), handoverNow (copy), handover (copy)
    local PredictLead = p402.C.PredictLead;
    local Clock = u401.Clock;
    local v406 = u401.Now();
    local Run = p403.Run;
    local u407 = Clock.Lead or 0;
    local v408 = u407 ~= 0 and true or (Clock.LeadTarget or 0) ~= 0;
    local v409 = v406 - (p402.LeadAt or (-1 / 0)) >= PredictLead.Every;
    local v410 = nil;

    if v409 and not (p402.Handover and v408) and (Run and (Run.Kind == "Live" and not Run.Ended)) then
        p402.LeadAt = v406;
        local v411 = read(u401.Players);
        local Listeners = u401.LeadRule.Listeners;
        local v412 = type(v411) ~= "number" and 1 or v411;
        local v413;

        if u401.FakeSolo == nil then
            v413 = false;
        else
            v413 = u401.FakeSolo() == true;
        end;

        local u414 = Listeners("Live", v412, v413);

        if u414 or u407 > 0 then
            v410 = u7.PredictLead(function(p415) -- Line: 1338
                -- upvalues: u401 (copy), Run (copy), u407 (copy), u414 (copy)
                return u401.LeadRule.Want(Run, p415, u407, u414);
            end, Clock.ServerNow() - p402.Session.StartTime + u407, PredictLead.Ahead, PredictLead.Step);
        end;
    end;

    if p402.Handover then
        if v409 and not (v408 or (v410 ~= nil or not handedOver(p402))) then
            handoverEnd(p402, u401, p403.Conductor, p405);
        end;
    else
        if v408 then
            handoverNow(p402, u401, p403.Conductor);

            return;
        end;

        if v410 then
            handover(p402, u401, p405, v410);
        end;
    end;
end;

local function newSong(p416, p417, p418, p419) -- Line: 1355
    -- upvalues: u21 (ref), u18 (copy), u7 (copy), u20 (ref), u10 (copy), read (copy)
    local Session = p418.Session;
    local SongId = Session.SongId;
    local v420;

    if u21 then
        v420 = u21.Songs[SongId];
    elseif SongId == nil then
        v420 = nil;
    else
        local v421 = u18.Rows[SongId];

        if v421 == nil then
            v421 = u7.Unpack(u20 or u10, SongId) or false;
            u18.Rows[SongId] = v421;
        end;

        v420 = v421 or nil;
    end;

    if type(v420) ~= "table" then
        return {
            State = "Done",
            Other = true,
            Id = Session.Id,
            SongId = Session.SongId
        };
    end;

    local v422 = {};

    for i in v420.Chairs do
        table.insert(v422, i);
    end;

    table.sort(v422);
    local v423 = {
        State = "Pending",
        Live = 0,
        Covered = 0,
        DriftMax = 0,
        Hooks = nil,
        Gen = 0,
        Fault = nil,
        Id = Session.Id,
        SongId = Session.SongId,
        MF = v420
    };
    local v424;

    if u21 then
        v424 = u21.Version;
    else
        v424 = (u20 or u10).Version;
    end;

    v423.Version = v424;
    v423.Session = Session;
    v423.Mode = p419;
    local v425 = read(p416.AE.DeviceTag);
    v423.Device = type(v425) ~= "string" and "?" or v425;
    v423.C = p417;
    v423.Chair = p418.Chair;
    v423.LiveBy = {};
    v423.Fallbacks = {};
    v423.Frames = {};
    v423.Files = {};
    v423.Chairs = {};
    v423.Channels = {};
    v423.Spb = v420.SecPerBeat;
    v423.QuietSt = {};
    local SongId2 = Session.SongId;
    local v426 = read(p416.Title, SongId2);

    if type(v426) ~= "string" or v426 == "" then
        v426 = tostring(SongId2);
    end;

    v423.Title = v426;
    v423.Prep = {};
    v423.Order = v422;
    v423.ArgBand = {};
    v423.ArgOwn = {};
    v423.Moves = {};
    v423.Mem = {};
    v423.FileWhy = {};

    return v423;
end;

local function loadedOf(p427, p428, p429, p430) -- Line: 1380
    local v431 = nil;
    local v432 = {};

    for _, v in p427.LoadOrder do
        local v433 = v;

        for _, v2 in p428 and (p428.Files or {}) or {} do
            if v2.I == v433 then
                local v434 = {
                    Part = v2.M.Part or string.sub(v2.Name, 1, 1),
                    S = v2.ReadyS
                };
                table.insert(v432, v434);

                if v2.Asked and v2.ReadyS then
                    v431 = math.max(v431 or (-1 / 0), v2.Asked + v2.ReadyS);
                end;
            end;
        end;
    end;

    local v435;

    if v431 then
        v435 = p429 + p430 - v431;
    else
        v435 = v431;
    end;

    return v432, v435, v431 and p428.Since and v431 - p428.Since;
end;

local function report(u436, u437, p438) -- Line: 1398
    -- upvalues: u18 (copy), u7 (copy)
    if u437.Reported then
        return;
    end;

    u437.Reported = true;
    u18.Last = p438;
    pcall(u436.Print, "[JBS] audio: band tracks: " .. p438);

    if u436.SetAttr then
        pcall(u436.SetAttr, u437.C.CheckAttribute, p438);
    end;

    u18.Dirty = true;
    local u439 = 0;

    for _ in u437.Files do
        u439 = u439 + 1;
    end;

    if u439 == 0 and not u437.Fault then
        return;
    end;

    local v440 = u18;
    v440.Songs = v440.Songs + 1;
    local Report = u437.C.Report;

    if u437.Fault or (u18.Songs <= Report.First or (u18.Songs - Report.First) % Report.Every == 0) then
        pcall(function() -- Line: 1419
            -- upvalues: u436 (copy), u7 (ref), u437 (copy), u439 (ref)
            u436.Report("AudioHealth", u7.ReportText({
                No = u437.MF.No,
                Files = u439,
                Why = u437.Fault,
                Load = u437.LoadS,
                Mem = u7.MemUp(u437.Mem)
            }));
        end);
    end;
end;

local function playingStatus(p441, p442) -- Line: 1426
    -- upvalues: u18 (copy)
    u18.Status = "Playing " .. p441.Title .. " from its files." .. (not p442 and "" or " Your notes play live on top of the " .. p442 .. " file.");
    u18.Dirty = true;
end;

local function skip(p443, p444, p445, p446) -- Line: 1431
    -- upvalues: u18 (copy), report (copy), u7 (copy), u14 (copy)
    p444.State = "Done";
    p444.Why = p445;

    if p446 then
        p444.Fault = p444.Fault or p446;
    end;

    if p444.Set then
        u18.L:Drop(p444.Set);
        p444.Set = nil;
        p444.Files = {};
    end;

    report(p443, p444, u7.HealthText({
        Played = false,
        Song = p444.Title,
        Mode = p444.Mode,
        Device = u14[p444.Device] or p444.Device,
        Reason = p445,
        Loaded = p444.Loaded,
        LoadedAhead = p444.LoadedAhead
    }));
    u18.Status = "Last song: " .. p444.Title .. ", played live (" .. p445 .. ").";
end;

local function mixNow(p447) -- Line: 1448
    local MixTest = p447.AE.MixTest;
    local v448;

    if MixTest then
        v448 = MixTest.Mix;
    else
        v448 = MixTest;
    end;

    if MixTest then
        MixTest = MixTest.Health;
    end;

    if type(v448) == "table" and type(MixTest) == "table" then
        return v448.Level or 0, MixTest.Gaps or 0;
    end;

    return nil, nil;
end;

local function healthOf(p449, p450) -- Line: 1457
    -- upvalues: u14 (copy), u8 (copy), read (copy), u18 (copy)
    local v451 = {
        Played = true,
        Song = p450.Title,
        Mode = p450.Mode,
        Device = u14[p450.Device] or p450.Device,
        Chair = p450.OwnChair,
        OwnLive = p450.OwnLive,
        OnTop = p450.OnTop,
        Moves = p450.Moves,
        Settling = p450.Settling,
        Reloads = p450.Reloads,
        Loaded = p450.Loaded,
        LoadedAhead = p450.LoadedAhead,
        Channels = p450.Tones,
        Memory = p450.Mem
    };
    local v452 = 0;
    local v453 = {};

    for _, v in p450.Files do
        v452 = v452 + 1;
        local v454;

        if v.Late == nil then
            v454 = false;
        else
            v454 = v.Late;
        end;

        table.insert(v453, v454);
    end;

    v451.Files = {
        Playing = v452,
        Of = #p450.MF.Files
    };
    v451.Ahead = p450.Ahead;
    v451.StartLate = v453;
    local v455 = 0;
    local v456 = 0;
    local v457 = 0;
    local v458 = {};

    for i, v in p450.Chairs do
        v455 = v455 + 1;

        if v.Covered and (i ~= p450.OwnChair or (p450.Own ~= nil or v.Sec ~= nil)) then
            v456 = v456 + 1;
        end;
    end;

    for i, v in p450.Channels do
        if v.Covered then
            v457 = v457 + (v.Members and 1 or 0);
        elseif v.Why ~= "its file is not playing" then
            local v459 = i .. " (" .. tostring(v.Why) .. ")";
            table.insert(v458, v459);
        end;
    end;

    table.sort(v458);
    v451.Chairs = {
        Covered = v456,
        Of = v455,
        Sections = v457,
        Not = v458
    };
    v451.Notes = p450.Covered + (not p450.Own and 0 or p450.Own.Count.Chart + p450.Own.Count.Fill);
    v451.Live = p450.Live;
    v451.LiveBy = p450.LiveBy;

    if p450.Own then
        v451.Own = p450.Own.Count;
    end;

    v451.DriftMaxMs = p450.DriftMax * 1000;
    local Drift = p449.Clock.Drift;
    local v460;

    if type(Drift) == "table" then
        v460 = Drift.Snaps or nil;
    else
        v460 = nil;
    end;

    v451.Snaps = type(v460) ~= "number" and 0 or v460 - (p450.Snaps0 or v460);
    v451.CaughtUp = p450.CaughtUp;
    v451.Fallbacks = p450.Fallbacks;
    local Lean = p449.AE.Lean;

    if type(Lean) == "table" and (Lean.On and type(Lean.Peak) == "table") then
        local v461 = Lean.Voices and Lean.Voices.Limit;
        v451.Peak = string.format("device peak %d of %s (tracks %d)", Lean.Peak.N or 0, type(v461) ~= "number" and "?" or tostring(v461), v452 * p450.C.VoicesPerFile);
    end;

    if #p450.Frames > 0 then
        local v462 = u8.Quantile(p450.Frames, 0.95);
        local v463;

        if v462 then
            v463 = v462 * 1000;
        else
            v463 = nil;
        end;

        v451.FrameP95Ms = v463;
    end;

    if p450.Sounds0 then
        local v464 = read(p449.SoundsMb);
        local v465;

        if type(v464) == "number" then
            v465 = v464 - p450.Sounds0;
        else
            v465 = nil;
        end;

        v451.SoundsMb = v465;
    end;

    local Mem = p450.Mem;
    local Mem2 = p450.Mem;
    local v466 = read(p449.TotalMb);
    local MemFirst = u18.MemFirst;
    Mem.End = v466;
    Mem2.First = MemFirst;
    local MixTest = p449.AE.MixTest;
    local v467;

    if MixTest then
        v467 = MixTest.Mix;
    else
        v467 = MixTest;
    end;

    if MixTest then
        MixTest = MixTest.Health;
    end;

    local v468, v469;

    if type(v467) == "table" and type(MixTest) == "table" then
        v468 = v467.Level or 0;
        v469 = MixTest.Gaps or 0;
    else
        v468 = nil;
        v469 = nil;
    end;

    if p450.Mix0 and v468 then
        v451.MixLevel = {
            From = p450.Mix0,
            To = v468,
            Gaps = v469 - p450.Gaps0
        };
    end;

    return v451;
end;

local function finish(p470, p471, p472) -- Line: 1521
    -- upvalues: detach (copy), report (copy), u7 (copy), healthOf (copy), u18 (copy)
    if p471.State == "Ending" or p471.State == "Done" then
        return;
    end;

    if p471.Cond then
        detach(p471, p471.Cond);
    end;

    local Lean = p470.AE.Lean;

    if type(Lean) == "table" then
        Lean.Fixed = 0;
    end;

    p471.EndWhy = p472;

    if p471.M == nil or (p471.PlayAt == nil or p471.M < p471.PlayAt) then
        for _, v in p471.Files do
            if v.PlayId ~= nil then
                pcall(v.F.Player.Cancel, v.F.Player, v.PlayId);
            end;
        end;

        p471.StopAt = (-1 / 0);
    else
        p471.StopAt = (p471.Te or p471.M) + p471.C.Ramp + 0.02;
    end;

    for _, v in p471.Files do
        if v.State == "Playing" then
            v.State = "Ending";
        end;
    end;

    p471.EndX = (p471.XTe or (-1 / 0)) + p471.GB + p471.RB;

    if p471.Own then
        p471.Own.KeepTo = nil;
    end;

    p471.Gen = p471.Gen + 1;
    p471.State = "Ending";

    if p472 ~= "played" then
        table.insert(p471.Fallbacks, "ended: " .. p472);
    end;

    report(p470, p471, u7.HealthText((healthOf(p470, p471))));
    u18.Status = "Last song: " .. p471.Title .. ", from its files" .. (p472 == "played" and "." or " until " .. p472 .. ".");
end;

local function closeAll(p473) -- Line: 1562
    -- upvalues: u18 (copy)
    for _, v in p473.Files do
        for _, v2 in { v.F.Band, v.F.Own } do
            for _, v3 in v2 do
                if v3 and math.abs((v3.Volume or 0) - 0) > 0.0001 then
                    v3.Volume = 0;
                end;
            end;
        end;
    end;

    p473.State = "Done";
    u18.L:Drop(p473.Set);
    p473.Set = nil;
end;

local function marksNow(p474) -- Line: 1576
    -- upvalues: u18 (copy)
    if u18.Marks == nil then
        return p474.Marks == true;
    end;

    return u18.Marks;
end;

local function prepChair(p475, p476, p477, p478, p479, p480) -- Line: 1587
    -- upvalues: u18 (copy), u7 (copy), u9 (copy)
    local v481;

    if u18.Marks == nil then
        v481 = p475.Marks == true;
    else
        v481 = u18.Marks;
    end;

    local v482 = p477.Prep[p478];

    if v482 and (v482.Part == p479 and v482.Marks == v481) then
        return v482;
    end;

    local Spb = p477.Spb;
    local v483;

    if p479 then
        v483 = p479.Instrument;
    else
        v483 = p479;
    end;

    local success, result = pcall(p475.Instruments.Get, v483);

    if success then
        if type(result) == "table" then
            success = result.Kit == true;
        else
            success = false;
        end;
    end;

    local table_clone_ret = table.clone(p479.Events);
    local v484;

    if p477.MF.Chairs[p478] and p477.MF.Chairs[p478].Group then
        table_clone_ret, v484 = u7.FileEvents(table_clone_ret, u7.LeftOut(p480, p478));
    else
        v484 = nil;
    end;

    local v485 = u7.Gaps(table_clone_ret, Spb, success, p476.Rest);
    local v486 = {
        Part = p479,
        Marks = v481,
        Inst = v483,
        Kit = success,
        Sum = u9.PartSum(p478, p479.Instrument, p479.Events, v481),
        Events = table_clone_ret,
        Keys = v484,
        Rests = u7.Rests(v485, (p476.Guard + p476.Ramp) / Spb),
        Union = u7.Union(v485),
        Onsets = u7.Onsets(table_clone_ret),
        Due = u7.Union(u7.Gaps(table_clone_ret, Spb, false, p476.Rest, p476.Dropout.Note / Spb))
    };
    p477.Prep[p478] = v486;

    return v486;
end;

local function prepStep(p487, p488, p489, p490) -- Line: 1610
    -- upvalues: u18 (copy), prepChair (copy)
    if p490 then
        p490 = p490.Plan;
    end;

    local v491;

    if p490 then
        v491 = p490.Parts;
    else
        v491 = p490;
    end;

    if type(v491) ~= "table" then
        return true;
    end;

    local v492 = 0;

    for _, v in p489.Order do
        local v493 = v491[v];
        local v494 = p489.Prep[v];

        if type(v493) == "table" then
            if v494 and v494.Part == v493 then
                local v495;

                if u18.Marks == nil then
                    v495 = p487.Marks == true;
                else
                    v495 = u18.Marks;
                end;

                if v494.Marks ~= v495 then
                    prepChair(p487, p488, p489, v, v493, p490);
                    v492 = v492 + 1;

                    if p488.PrepPerFrame <= v492 then
                        return false;
                    end;
                end;
            else
                prepChair(p487, p488, p489, v, v493, p490);
                v492 = v492 + 1;

                if p488.PrepPerFrame <= v492 then
                    return false;
                end;
            end;
        end;
    end;

    return true;
end;

local function levelsWhy(p496, p497, p498, p499, p500, p501) -- Line: 1632
    -- upvalues: u7 (copy), read (copy)
    local AE = p496.AE;
    local MF = p497.MF;
    local SongId = p497.SongId;
    local LevelsWhy = u7.LevelsWhy;
    local v502 = {
        Gain = read(AE.ChairGain, p499),
        GainInst = read(AE.ChairGain, p499, false, p500),
        Level = read(AE.ChairLevel, p499, p500, false, SongId),
        LevelSolo = read(AE.ChairLevel, p499, p500, true, SongId),
        Mix = read(p498.SongMix, p498, p499),
        BookGain = MF.Gain[p499],
        BookMix = MF.Mix[p499]
    };
    local v503;

    if p499 == "ACCESSORY" then
        v503 = MF.Acc;
    else
        v503 = nil;
    end;

    v502.Acc = v503;
    v502.Tol = p497.C.LevelTol;
    v502.Own = p501 and {
        Gain = read(AE.ChairGain, p499, true, p500),
        Level = read(AE.ChairLevel, p499, p500, false, SongId, true),
        Base = MF.OwnBase[p499]
    } or nil;

    return LevelsWhy(v502);
end;

local function partWhy(p504, p505, p506, p507, p508, p509) -- Line: 1643
    -- upvalues: levelsWhy (copy)
    return not p508 and "no part" or (p508.Sum ~= p509.Sum and "stale" or ((p506.Cursor and (p506.Cursor[p507] or 1) or 1) ~= 1 and "already started" or levelsWhy(p504, p505, p506, p507, p508.Inst, false)));
end;

local function channel(p510, p511, p512, p513) -- Line: 1656
    local v514 = p510.Files[p512.File];
    local v515;

    if v514 then
        v515 = v514.F.Band[p511];
    else
        v515 = v514;
    end;

    local v516 = not v514 and "its file is not playing" or ((v514.F.NoEmitter[p511] or not v515) and "no speaker" or (v514.F.NoFx[p511] and "no effects" or p513));
    local v517 = {
        CoverFrom = (-1 / 0),
        LiveFrom = (1 / 0),
        LiveWhy = nil,
        Id = p511,
        File = p512.File,
        Pin = p512.Pin,
        Restore = p512.Restore or 1,
        Fader = v515,
        Covered = v516 == nil,
        Why = v516,
        Intervals = {},
        LevelSt = {}
    };
    p510.Channels[p511] = v517;

    return v517;
end;

local u518 = {
    stale = "X",
    ["stale solo"] = "X",
    ["level not baked"] = "X",
    ["no part"] = "X",
    ["no speaker"] = "E",
    ["no effects"] = "E"
};

local function layOut(p519, p520, p521, p522) -- Line: 1676
    -- upvalues: u9 (copy), prepChair (copy), levelsWhy (copy), u7 (copy), u518 (copy), channel (copy)
    local MF = p521.MF;
    local v523 = type(MF.Groups) ~= "table" and {} or MF.Groups;
    local v524 = u9.SlotSum(p522.Plan) ~= MF.Slots;

    for i, v in MF.Chairs do
        local v525 = p522.Plan.Parts[i];
        local v526;

        if v525 then
            v526 = prepChair(p519, p520, p521, i, v525, p522.Plan);
        else
            v526 = nil;
        end;

        local v527 = not v526 and "no part" or (v526.Sum ~= v.Sum and "stale" or ((p522.Cursor and (p522.Cursor[i] or 1) or 1) ~= 1 and "already started" or levelsWhy(p519, p521, p522, i, v526.Inst, false)));
        local v528 = v.Group and v523[v.Group];

        if v527 == nil and v524 then
            local v529;

            if v528 then
                v529 = MF.Out[v.Group] == true and true or #u7.LeftOut(p522.Plan, i) > 0;
            elseif i == "ACCESSORY" then
                v529 = MF.Acc ~= nil;
            else
                v529 = false;
            end;

            v527 = v529 and "stale solo" or v527;
        end;

        if u518[v527] then
            p521.Fault = p521.Fault or u518[v527];
        end;

        local v530;

        if v528 then
            v530 = {
                Covered = false,
                Id = i,
                File = v528.File,
                Pin = v528.Pin,
                Why = v527,
                Intervals = {}
            };
        else
            v530 = channel(p521, i, v, v527);
            v530.OwnGain = v.OwnGain or 1;
        end;

        v530.Set = setmetatable({}, {
            __mode = "k"
        });
        v530.Kit = false;

        if v526 then
            local Kit = v526.Kit;
            local Events = v526.Events;
            local Rests = v526.Rests;
            local Union = v526.Union;
            local Onsets = v526.Onsets;
            local Due = v526.Due;
            local Keys = v526.Keys;
            v530.Inst = v526.Inst;
            v530.Kit = Kit;
            v530.Events = Events;
            v530.Rests = Rests;
            v530.Union = Union;
            v530.Onsets = Onsets;
            v530.Due = Due;
            v530.Keys = Keys;
        end;

        p521.Chairs[i] = v530;
    end;

    for i, v in v523 do
        local v531 = i;
        local v532 = v;
        local v533 = nil;
        local v534 = {};
        local v535 = {};
        local v536 = {};

        for _, v2 in v.Members do
            local v537 = p521.Chairs[v2];
            local v538 = not v537 and "no part" or v537.Why;

            if v538 then
                v533 = v533 or v2 .. " " .. v538;
            end;

            for _, v3 in v537 and (v537.Events or {}) or {} do
                table.insert(v534, v3);
            end;

            table.insert(v535, v537 and (v537.Union or {}) or {});
            table.insert(v536, v537 and v537.Due or {});
        end;

        local v539 = channel(p521, v531, v532, p520.HornSection == "Live" and (p521.OwnChair and table.find(v532.Members, p521.OwnChair)) and (v533 or "your section plays live") or v533);
        local Speaker = v532.Speaker;
        v539.Members = v532.Members;
        v539.Speaker = Speaker;
        local v540 = u7.UnionOf(v535);
        local v541 = u7.UnionOf(v536);
        v539.Events = v534;
        v539.Union = v540;
        v539.Due = v541;
        v539.Rests = u7.Rests(u7.GapsOf(v539.Union), (p520.Guard + p520.Ramp) / p521.Spb);

        for _, v2 in v532.Members do
            local v542 = p521.Chairs[v2];

            if v542 then
                local Covered = v539.Covered;
                local v543;

                if v539.Why then
                    v543 = v531 .. ": " .. v539.Why;
                else
                    v543 = nil;
                end;

                v542.Sec = v539;
                v542.Covered = Covered;
                v542.Why = v543;
            end;
        end;
    end;

    for _, v in p521.Channels do
        if u518[v.Why] then
            p521.Fault = p521.Fault or u518[v.Why];
        end;
    end;
end;

local function ownFrom(p544, p545, p546, p547, p548) -- Line: 1743
    -- upvalues: levelsWhy (copy)
    local v549 = p545.Chairs[p548];

    if p547.Beat == nil then
        return nil, "no OwnBeat on this device";
    end;

    if p546.FromT ~= nil then
        return nil, "joined mid-song";
    end;

    if not p546.Run or p546.Run.Kind ~= "Live" then
        return nil, "no run of yours";
    end;

    if not (v549 and v549.Covered) then
        return nil, "its track is " .. tostring(v549 and v549.Why or "missing");
    end;

    if p545.MF.OwnOff[p548] then
        return nil, "your part differs too much in the file";
    end;

    local v550 = levelsWhy(p544, p545, p547, p548, v549.Inst, true);

    if v550 then
        p545.Fault = p545.Fault or "X";

        return nil, v550;
    end;

    local success, result = pcall(p544.Root);
    local v551 = success and (result and result:FindFirstChild("Mine")) or nil;

    if v551 then
        return v551, nil;
    end;

    return v551, "no Mine bus";
end;

local function commit(u552, p553, p554, p555, p556, u557, p558, p559) -- Line: 1765
    -- upvalues: u18 (copy), u7 (copy), u8 (copy), layOut (copy), ownFrom (copy), skip (copy), read (copy), castUpdate (copy), floorBeat (copy), offsetMedian (copy), makeHooks (copy), attach (copy)
    local Conductor = p555.Conductor;
    local MF = p554.MF;
    local SecPerBeat = MF.SecPerBeat;
    p554.Set = u18.L:Take(p554.SongId);
    p554.PlayAt = u557;
    p554.AtB0 = p558;
    p554.Ahead = u557 - p556;
    p554.M = p556;
    local v560 = p553.Ramp / SecPerBeat;
    p554.GB = p553.Guard / SecPerBeat;
    p554.RB = v560;

    function p554.BeatOfMixer(p561) -- Line: 1772
        -- upvalues: u7 (ref), MF (copy), u557 (copy)
        return u7.BeatOf(MF, u557, p561);
    end;

    function p554.MixerOfBeat(p562) -- Line: 1775
        -- upvalues: u7 (ref), MF (copy), u557 (copy)
        return u7.MixerOf(MF, u557, p562);
    end;

    function p554.MixerAtSong(p563) -- Line: 1778
        -- upvalues: u552 (copy), Conductor (copy)
        return u552.Clock.MixerAt(Conductor.StartTime + p563);
    end;

    local Preamble = MF.Preamble;
    p554.EndFile = Preamble.Tail.SyncAt - 0.1;
    p554.JudgeAt = u557 + MF.BandAt - p553.RewindLead - 0.05;
    p554.PreClose = {
        A = (-1 / 0),
        B = MF.B0 + (Preamble.To + 0.05 + 0.065 - MF.BandAt) / SecPerBeat + p554.GB + p554.RB
    };
    p554.EndClose = {
        B = (1 / 0),
        A = MF.B0 + (p554.EndFile - MF.BandAt) / SecPerBeat
    };

    for _, v in p559 do
        p554.Files[v.I] = {
            State = "Playing",
            Place = nil,
            Speed = 1,
            QuietSince = nil,
            I = v.I,
            F = v,
            Name = v.Name,
            Heads = {}
        };
    end;

    local Chair = p555.Chair;
    p554.OwnChair = Chair;
    p554.OwnNow = Chair;
    p554.XNow = p554.BeatOfMixer(p556);
    p554.XTe = p554.BeatOfMixer(p556 + u8.ThawLead(u552.AE.MixTest.Warm, true));
    p554.ANow = p554.XTe + p554.GB + p554.RB;
    p554.ANext = p554.ANow;
    local v564 = u8.BlockOf(u18.Steps);

    if not v564 or v564 > 1.5 * u8.Block then
        v564 = u8.Block;
    end;

    p554.Block = v564;
    p554.Long = 0;
    p554.Early = 0;
    p554.CaughtUp = {
        N = 0,
        Most = 0,
        At = (-1 / 0)
    };
    layOut(u552, p553, p554, Conductor);
    local v565 = nil;
    local v566 = Chair and p554.Chairs[Chair] and p554.Chairs[Chair].Sec;

    if v566 then
        local v567;

        if v566.Covered then
            v567 = v566.Id;
        else
            v567 = nil;
        end;

        p554.OnTop = v567;
        local v568;

        if v566.Covered then
            v568 = nil;
        else
            v568 = v566.Why == "your section plays live" and "your section plays live" or "its section plays live: " .. tostring(p554.Chairs[Chair].Why);
        end;

        p554.OwnLive = v568;
    elseif p554.Mode == "BandOwn" and Chair then
        local v569;
        v565, v569 = ownFrom(u552, p554, p555, Conductor, Chair);
        p554.OwnLive = v569;
    end;

    if v565 then
        local v570 = p554.Chairs[Chair];
        v570.OwnFader = u18.L:OwnFader(p554.Files[v570.File].F, Chair, v565);

        if not v570.OwnFader then
            p554.OwnLive = "no fader for it";
            v565 = nil;
        end;
    end;

    for i, v in p554.Files do
        local v571 = v;
        local v572 = i;
        local v573 = false;

        for _, v2 in v.F.Channels do
            local v574 = p554.Channels[v2];

            if not v573 then
                if v574 == nil then
                    v573 = false;
                else
                    v573 = v574.Covered and (v2 ~= Chair and true or v565 ~= nil);
                end;
            end;
        end;

        if not v573 then
            p554.Files[v572] = nil;

            for _, v2 in v571.F.Channels do
                local v575 = p554.Channels[v2];

                if v575 and v575.Covered then
                    v575.Covered = false;
                    v575.Why = "its file is not playing";
                end;
            end;

            table.insert(p554.Fallbacks, "not played: " .. v571.Name .. " (no chair of it from the track)");
        end;
    end;

    if next(p554.Files) == nil then
        local v576 = {};
        local v577 = {};

        for _, v in p554.Chairs do
            local v578 = v.Why or "?";
            v576[v578] = (v576[v578] or 0) + 1;
        end;

        for i, v in v576 do
            table.insert(v577, string.format("%s %d", i, v));
        end;

        table.sort(v577);
        skip(u552, p554, "no chair can play from the tracks: " .. table.concat(v577, ", "));

        return;
    end;

    if v565 then
        local v579 = p554.Chairs[Chair];
        v579.OwnSt = {};
        v579.BandSt = {};
        p554.Own = {
            First = 1,
            LastTrack = (-1 / 0),
            LastCut = (-1 / 0),
            LastLive = (-1 / 0),
            HeldTo = (-1 / 0),
            AskedTo = (-1 / 0),
            Open = nil,
            Permanent = false,
            AutoIdx = 1,
            Spans = {},
            Closed = {},
            Decided = {},
            Groups = {},
            GroupB = {},
            GroupLast = {},
            GroupEnd = {},
            Wait = {},
            Chart = Conductor.Chart,
            Count = {
                Chart = 0,
                Closed = 0,
                Kept = 0,
                LetGo = 0,
                Fill = 0,
                Lost = 0
            }
        };
        local v580 = read(u552.Instruments.Get, v579.Inst);
        local Own = p554.Own;
        local v581;

        if type(v580) == "table" then
            v581 = v580.Mono == true;
        else
            v581 = false;
        end;

        Own.Mono = v581;
    end;

    for _, v in p554.Files do
        local v582 = v;
        local v583 = {};

        for _, v2 in v.F.Channels do
            local v584 = p554.Channels[v2];

            if v584 and v584.Due then
                table.insert(v583, v584.Due);
            end;
        end;

        v582.Due = u7.UnionOf(v583);
        v582.DueAt = 1;
        v582.Reader = u8.NewReader(p554.Block);
    end;

    castUpdate(p554, u552, Conductor, floorBeat(p554, u552, p556));

    for _, v in p554.Files do
        local Player = v.F.Player;
        Player.TimePosition = 0;
        local success, result = pcall(Player.Play, Player, u557);

        if not success then
            result = nil;
        end;

        v.PlayId = result;
        pcall(Player.Stop, Player, u557 + p554.EndFile);
        v.F.Played = true;
    end;

    if u18.Tones == nil then
        p554.ToneJob = {
            Reads = 0,
            M = nil,
            Files = {}
        };

        for i, v in p554.Files do
            local Files = p554.ToneJob.Files;
            local v585 = {
                F = v.F,
                Ans = read(u18.L.Tones, u18.L, v.F) or {},
                Want = Preamble.PinHz[i] or {},
                Sums = {},
                Peaks = {}
            };
            table.insert(Files, v585);
        end;
    end;

    p554.Offset0 = offsetMedian(u552, 1) or u552.Clock.MixerOffset;
    p554.Snaps0 = type(u552.Clock.Drift) ~= "table" and 0 or u552.Clock.Drift.Snaps;
    local MixTest = u552.AE.MixTest;
    local v586;

    if MixTest then
        v586 = MixTest.Mix;
    else
        v586 = MixTest;
    end;

    if MixTest then
        MixTest = MixTest.Health;
    end;

    local v587, v588;

    if type(v586) == "table" and type(MixTest) == "table" then
        v587 = v586.Level or 0;
        v588 = MixTest.Gaps or 0;
    else
        v587 = nil;
        v588 = nil;
    end;

    p554.Mix0 = v587;
    p554.Gaps0 = v588;
    p554.Mem.Before = u18.MemBefore;
    u18.MemFirst = u18.MemFirst or u18.MemBefore;

    if u552.MemTagged and u552.MemTagged() then
        local v589 = read(u552.SoundsMb);

        if type(v589) ~= "number" then
            v589 = nil;
        end;

        p554.Sounds0 = v589;
    end;

    local v590 = 0;

    for _ in p554.Files do
        v590 = v590 + 1;
    end;

    local Lean = u552.AE.Lean;

    if type(Lean) == "table" then
        Lean.Fixed = v590 * p553.VoicesPerFile;
    end;

    p554.Hooks = makeHooks(p554);
    p554.State = "Playing";
    attach(p554, Conductor);
    local OnTop = p554.OnTop;
    u18.Status = "Playing " .. p554.Title .. " from its files." .. (not OnTop and "" or " Your notes play live on top of the " .. OnTop .. " file.");
    u18.Dirty = true;
end;

local function waitOver(p591, p592, p593, p594, p595) -- Line: 1913
    -- upvalues: loadedOf (copy), u18 (copy), u7 (copy)
    local v596 = 0;

    for _, v in p593 and (p593.Files or {}) or {} do
        v596 = v596 + (v.ReadyS == nil and 0 or 1);
    end;

    local v597, v598, v599 = loadedOf(p591, p593, p594, p595);
    p592.Loaded = v597;
    p592.LoadedAhead = v598;
    p592.LoadS = v599;
    u18.St = u7.LoadLevel(u18.St, {
        InTime = v596,
        Window = not (p593 and p593.Since) and 0 or p594 - p593.Since
    }, p591.GiveUp);
    u18.L.Level = u18.St.Level;
end;

local u600 = {
    Tempo = "X",
    Version = "X",
    NoSet = "L"
};

local function gateCode(p601, p602) -- Line: 1925
    -- upvalues: u7 (copy), u600 (copy)
    local v603 = nil;

    for _, v in u7.GateWords do
        if table.find(p601, v[2]) then
            if not u600[v[1]] then
                return nil;
            end;

            v603 = v603 or u600[v[1]];
        end;
    end;

    return v603 == "L" and p602 and "G" or v603;
end;

local function pendingStep(p604, p605, p606, p607, p608, p609) -- Line: 1938
    -- upvalues: modeNow (copy), uploaded (copy), skip (copy), prepStep (copy), read (copy), u7 (copy), u18 (copy), waitOver (copy), gateCode (copy), u11 (copy), commit (copy)
    local MF = p606.MF;
    local Session = p606.Session;
    local SecPerBeat = MF.SecPerBeat;
    local Clock = p604.Clock;
    p606.Mode = modeNow(p604, p605);

    if not uploaded(p604, p605, MF) then
        skip(p604, p606, "the track files are not uploaded yet");

        return;
    end;

    local v610 = prepStep(p604, p605, p606, p607.Conductor);

    if p608 == nil then
        local v611 = read(Clock.ServerNow);

        if type(v611) == "number" and Session.StartTime + MF.B0 * SecPerBeat < v611 then
            skip(p604, p606, "no mixer clock");
        end;

        return;
    end;

    local v612 = Clock.MixerAt(Session.StartTime + MF.B0 * SecPerBeat);
    local v613 = v612 - MF.BandAt;
    local v614 = read(p604.AE.BandLead);
    local v615 = u7.Deadline(v613, v612, type(v614) ~= "number" and 1.5 or v614, p605.Lead, p605.CommitMargin);
    local v616 = v615 <= p608 + 0.1;
    local v617;

    if v615 < p608 then
        v617 = not (p606.Waited and v613 - p608 >= 0.3);
    else
        v617 = false;
    end;

    local Conductor = p607.Conductor;
    local v618 = p604.Held or {};
    local Gameplay = p604.Gameplay;
    local v619;

    if Conductor then
        v619 = Conductor.Plan;
    else
        v619 = Conductor;
    end;

    local Set = u18.L.Set;

    if Set and (Set.SongId ~= p606.SongId or #Set.Files == 0) then
        Set = nil;
    end;

    local v620 = u18.St.Level == "Rest";
    local Gates = u7.Gates;
    local v621 = {
        HasSong = true,
        Mode = p606.Mode
    };
    local v622;

    if type(u18.Busy) == "function" then
        local v623;
        v622, v623 = pcall(u18.Busy);

        if v622 then
            v622 = v623 == true;
        end;
    else
        v622 = false;
    end;

    v621.Busy = v622;
    v621.Version = p606.Version;
    v621.Featured = Session.Featured;
    local v624;

    if v619 == nil or type(v619.SecPerBeat) ~= "number" then
        v624 = false;
    else
        v624 = math.abs(v619.SecPerBeat - SecPerBeat) <= 1e-9;
    end;

    v621.SpbOk = v624;
    v621.Cond = Conductor ~= nil;
    local v625;

    if Conductor == nil then
        v625 = false;
    else
        v625 = Conductor.Stopped == true;
    end;

    v621.Stopped = v625;
    local v626;

    if Conductor == nil then
        v626 = false;
    else
        v626 = Conductor.Silent == true;
    end;

    v621.Silent = v626;
    local v627;

    if Conductor == nil then
        v627 = false;
    else
        v627 = Conductor.Through == true;
    end;

    v621.Through = v627;
    v621.LocalKind = Gameplay.Local and Gameplay.Local.Kind;
    v621.Mixer = Clock.HasMixer();
    v621.Lead = Clock.Lead;
    v621.LeadTarget = Clock.LeadTarget;
    v621.Ready = p604.AE.Ready == true;
    v621.Set = Set ~= nil;
    v621.Held = {
        On = v618.On == true,
        Busy = (v618.Growing or 0) + (v618.Trying or 0) + (v618.Short or 0)
    };
    v621.Late = v617;
    v621.Last = v616;
    local v628 = Gates(v621);

    if v628.Wait then
        p606.Waited = true;

        return;
    end;

    if not v628.Ok then
        if v616 and not v617 then
            waitOver(p605, p606, Set, p609, v615 - p608);
        end;

        local v629 = table.concat(v628.Why, "; ") .. (v620 and Set == nil and " (they came too late before: none are loaded for some songs)" or "");
        local v630;

        if v617 then
            v630 = nil;
        else
            v630 = gateCode(v628.Why, v620);
        end;

        skip(p604, p606, v629, v630);

        return;
    end;

    if not (v610 or v616) then
        p606.Waited = true;

        return;
    end;

    local u631 = {};

    local function without(p632, p633) -- Line: 1998
        -- upvalues: u631 (copy)
        table.insert(u631, { p632, p633 });
    end;

    local v634 = {};
    local v635 = true;

    for i, v in MF.Files do
        if not u11.AssetOf(p604, p605, v) then
            local v636 = { tostring(v.Name or "File" .. i) .. " not uploaded yet", "R" };
            table.insert(u631, v636);
        end;
    end;

    for _, v in Set.Files do
        local Player = v.Player;

        if v.Asked == nil and u18.L.Level ~= "All" then
            table.insert(u631, { v.Name .. " not asked for (the files came too late before)", "G" });
        else
            local v637;

            if v.ReadyS == nil then
                v637 = false;
            else
                v637 = v.Player.IsReady == true;
            end;

            if v637 then
                if math.abs((Player.TimeLength or 0) - v.M.Seconds) > p605.LengthTol then
                    local v638 = { string.format("%s %.2f s long, expected %.2f s", v.Name, Player.TimeLength or 0, v.M.Seconds), "R" };
                    table.insert(u631, v638);
                    v635 = false;
                else
                    table.insert(v634, v);
                end;
            else
                table.insert(u631, { v.Name .. (v.Loaded and " not loaded (its sound was dropped; asked again)" or " not loaded"), "L" });
                v635 = false;
            end;
        end;
    end;

    if not (v635 or v616) then
        p606.Waited = true;

        return;
    end;

    waitOver(p605, p606, Set, p609, v615 - p608);

    for _, v in u631 do
        p606.Fault = p606.Fault or v[2];
        table.insert(p606.FileWhy, v[1]);
    end;

    if #v634 == 0 then
        skip(p604, p606, "no file ready: " .. table.concat(p606.FileWhy, "; "));

        return;
    end;

    local Reloads = Set.Reloads;
    p606.Settling = v628.Settling;
    p606.Reloads = Reloads;
    commit(p604, p605, p606, p607, p608, v613, v612, v634);

    for _, v in p606.FileWhy do
        table.insert(p606.Fallbacks, "not played: " .. v);
    end;
end;

local function ownUnasked(p639, p640) -- Line: 2042
    -- upvalues: ownSounds (copy), ownShut (copy)
    local Own = p639.Own;

    for i in p640.AtPress do
        local v641 = p640.GroupEvents[i];

        if Own.Decided[i] == nil and (v641 and v641[1].b > Own.AskedTo) then
            local _, v642, v643 = ownSounds(p639, i, v641[1]);
            Own.Decided[i] = "Live";
            ownShut(p639, v641[1].b, v642, v643, p639.ANow);
        end;
    end;
end;

local function ownStep(p644, p645, p646, p647) -- Line: 2056
    -- upvalues: ownUnasked (copy), ownCloseNow (copy), heardFromTrack (copy)
    local Own = p645.Own;

    if not Own then
        return;
    end;

    if p646.Chart ~= Own.Chart then
        Own.Chart = p646.Chart;

        for i in Own.Decided do
            if p646.Auto[i] == nil and not p646.Hit[i] then
                local Wait = Own.Wait;
                Own.Decided[i] = nil;
                Wait[i] = nil;
            end;
        end;
    end;

    if p645.Dt > 0.08 and not Own.Permanent then
        ownUnasked(p645, p646);
    end;

    for i, v in Own.Wait do
        if p646.Hit[i] or v < p645.XNow then
            Own.Wait[i] = nil;

            if not (Own.Permanent or p646.Hit[i]) then
                local Own2 = p645.Own;
                local Count = Own2.Count;
                Count.Closed = Count.Closed + 1;
                Own2.LastCut = math.max(Own2.LastCut, Own2.GroupLast[i] or (-1 / 0));
                ownCloseNow(p645, i);
            end;
        end;
    end;

    local v648 = p644.OwnBeat and p644.OwnBeat.LEAD or 0.07;

    while Own.Groups[Own.AutoIdx] do
        local v649 = Own.Groups[Own.AutoIdx];

        if v649.T > p647 + v648 then
            break;
        end;

        Own.AutoIdx = Own.AutoIdx + 1;

        if heardFromTrack(p645, v649.G) and type(p646.AutoLast) == "number" then
            if p646.Beat and p646.Beat.On then
                p646.AutoLast = math.max(p646.AutoLast, v649.G);
                p646.AutoAt = v649.T;
            end;

            if Own.Mono and type(p646.ReleaseOwn) == "function" then
                pcall(p646.ReleaseOwn, p646, v649.T);
            end;
        end;
    end;
end;

local function gateAt(p650, p651, p652) -- Line: 2105
    -- upvalues: u7 (copy)
    local v653 = u7.GateAt(p651, p652, p650.GB, p650.RB);

    if v653 < 1 then
        return math.max(v653, u7.GateAt(p651, p652 + p650.Early, p650.GB, p650.RB));
    end;

    return v653;
end;

local function writeFaders(u654, p655, p656, p657) -- Line: 2111
    -- upvalues: smooth (copy), closedList (copy), u7 (copy), u6 (copy)
    local C = p655.C;
    local v658 = p655.BeatOfMixer(p657);
    local v659 = (C.Guard + C.LevelRamp + math.clamp(p655.Dt or 0, 0, 0.1) * 2) / p655.Spb;
    local v660 = smooth(p655.QuietSt, p655.Quiet and 0 or 1, p657, C.Ramp);
    local success, result = pcall(function() -- Line: 2117
        -- upvalues: u654 (copy)
        return u654.Conductor.HearMistakes;
    end);

    if success then
        success = result == true;
    end;

    local Own = p655.Own;
    local ArgBand = p655.ArgBand;
    local ArgOwn = p655.ArgOwn;

    while Own and (Own.Spans[Own.First] and Own.Spans[Own.First].End < math.min(v658, p655.XNow)) do
        Own.First = Own.First + 1;
    end;

    for i, v in p655.Channels do
        local v661 = p655.Files[v.File];

        if v.Fader then
            local v662, v663;
            local v664 = 0;

            while true do
                if v664 == 0 then
                    v664 = -1;

                    if i == "DRUMS" then
                        v662 = v658 + v659;
                    else
                        v662 = v658;
                    end;

                    if v.OwnFader then
                        v664 = 2;
                        continue;
                    end;

                    v664 = 1;
                    continue;
                elseif v664 == 1 then
                    v664 = -1;
                    local v665;

                    if v.Covered and v661 and (i ~= p655.OwnNow or v.CloseX) then
                        local v666 = v.Speaker or i;
                        local v667;

                        if v.Members then
                            v667 = nil;
                        else
                            v667 = success and p656.Soft and (p656.Soft[i] and not p656:InSilent(i, v658)) and not p656:InSolo(i, v658);
                        end;

                        local v668 = p655.Chairs[v666];
                        local v669 = v.Restore * u6.Inst(v668.Inst);
                        local Level = C.Level;
                        local v670 = p656:SoloMix(v666, v662, v668.Inst, false, v668.Kit);
                        local SoftLevel = C.SoftLevel;
                        ArgBand.Restore = v669;
                        ArgBand.Level = Level;
                        ArgBand.SoloMix = v670;
                        ArgBand.Soft = v667;
                        ArgBand.SoftLevel = SoftLevel;
                        local v671 = u7.BandLevel(ArgBand);
                        local v672 = closedList(p655, v, false);
                        local v673 = u7.GateAt(v672, v658, p655.GB, p655.RB);

                        if v673 < 1 then
                            v673 = math.max(v673, u7.GateAt(v672, v658 + p655.Early, p655.GB, p655.RB));
                        end;

                        v665 = v673 * v660 * smooth(v.LevelSt, v671, p657, C.LevelRamp);
                    else
                        v665 = 0;
                    end;

                    local Fader = v.Fader;

                    if Fader and math.abs((Fader.Volume or 0) - v665) > 0.0001 then
                        Fader.Volume = v665;
                    end;

                    v664 = 6;
                    continue;
                elseif v664 == 2 then
                    v664 = -1;

                    if not (Own and (v.Covered and v661)) then
                        v664 = 3;
                        continue;
                    end;

                    v664 = 5;
                    continue;
                elseif v664 == 3 then
                    v664 = -1;
                    v663 = 0;
                    v664 = 4;
                    continue;
                elseif v664 == 4 then
                    v664 = -1;
                    local OwnFader = v.OwnFader;

                    if OwnFader and math.abs((OwnFader.Volume or 0) - v663) > 0.0001 then
                        OwnFader.Volume = v663;
                    end;

                    v664 = 1;
                    continue;
                elseif v664 == 5 then
                    v664 = -1;
                    local v674 = closedList(p655, v, true);
                    local v675 = u7.GateAt(v674, v658, p655.GB, p655.RB);

                    if v675 < 1 then
                        v675 = math.max(v675, u7.GateAt(v674, v658 + p655.Early, p655.GB, p655.RB));
                    end;

                    local v676 = v675 * v660;
                    local v677 = v.Restore * u6.Inst(v.Inst);
                    local OwnGain = v.OwnGain;
                    local OwnLevel = C.OwnLevel;
                    ArgBand.Restore = v677;
                    ArgBand.OwnGain = OwnGain;
                    ArgBand.OwnLevel = OwnLevel;
                    local v678 = u7.OwnLevel(ArgBand);
                    local FillLevel = C.FillLevel;
                    ArgOwn.Full = v678;
                    ArgOwn.Fill = FillLevel;
                    local v679 = u7.OwnTarget(Own.Spans, nil, v658, ArgOwn, Own.First);
                    local v680 = u7.OwnTarget(Own.Spans, nil, v658 + v659, ArgOwn, Own.First);
                    local v681;

                    if v680 == nil then
                        v681 = v679 or ArgOwn.Full;
                    else
                        v681 = v680 <= 0 and 0 or math.max(v680, v679 or 0);
                    end;

                    v663 = v676 * smooth(v.OwnSt, v681, p657, C.LevelRamp);

                    if i ~= p655.OwnNow or v.CloseX then
                        v664 = 4;
                        continue;
                    end;

                    local Level = C.Level;
                    local v682 = p656:SoloMix(i, v662, v.Inst, false, v.Kit);
                    ArgBand.Level = Level;
                    ArgBand.SoloMix = v682;
                    ArgBand.Soft = nil;
                    ArgBand.SoftLevel = nil;
                    local v683 = u7.BandLevel(ArgBand);
                    local Fader = v.Fader;
                    local v684 = v676 * smooth(v.BandSt, u7.OwnBandTarget(Own.Spans, v658 + v659, v683, Own.First), p657, C.LevelRamp);

                    if Fader and math.abs((Fader.Volume or 0) - v684) > 0.0001 then
                        Fader.Volume = v684;
                    end;

                    local OwnFader = v.OwnFader;

                    if OwnFader and math.abs((OwnFader.Volume or 0) - v663) > 0.0001 then
                        OwnFader.Volume = v663;
                    end;

                    v664 = 6;
                    continue;
                elseif v664 == 6 then
                    v664 = -1;
                    break;
                else
                    break;
                end;
            end;
        end;
    end;
end;

local function healthStep(p685, p686, p687) -- Line: 2181
    -- upvalues: u8 (copy), fallbackFile (copy), u7 (copy), fallbackAll (copy), offsetMedian (copy)
    local C = p686.C;
    local MF = p686.MF;
    local Preamble = MF.Preamble;

    for _, v in p686.Files do
        if v.State == "Playing" then
            local v688, v689, v690;
            local v691 = 0;

            while true do
                if v691 == 0 then
                    v691 = -1;
                    v688 = v.F.Player;
                    local Ear = v.F.Ear;

                    if Ear then
                        Ear = Ear.PeakLevel;
                    end;

                    v689 = type(Ear) ~= "number" and 0 or Ear;

                    if v.StartDone then
                        v691 = 13;
                        continue;
                    end;

                    local v692 = v.Reader.M == nil and true or v.Reader.M < p687;
                    v690 = u8.Feed(v.Reader, p687, v689);

                    if v692 and (v690 == nil and (v689 < u8.Thr and (p687 - 2 * p686.Block >= p686.PlayAt + Preamble.From + C.StartTol and p687 <= p686.PlayAt + Preamble.To))) then
                        v.Unheard = (v.Unheard or 0) + 1;
                    end;

                    if v690 then
                        v691 = 11;
                        continue;
                    end;

                    if (v.Unheard or 0) >= 2 and p686.JudgeAt <= p687 or p686.PlayAt + Preamble.To + 0.25 < p687 then
                        v691 = 9;
                        continue;
                    end;

                    if v688.IsReady == false then
                        v691 = 7;
                        continue;
                    end;

                    if p686.PlayAt + 0.3 >= p687 or (p687 >= p686.PlayAt + p686.EndFile - 0.2 or v688.IsPlaying ~= false) then
                        v.Idle = nil;
                        v691 = 1;
                        continue;
                    end;

                    v.Idle = v.Idle or p687;

                    if p687 - v.Idle >= 0.5 then
                        v691 = 5;
                        continue;
                    end;

                    v691 = 1;
                    continue;
                elseif v691 == 1 then
                    v691 = -1;

                    if p686.PlayAt + 2 <= p687 and (p687 < p686.PlayAt + p686.EndFile - 0.5 and v.Idle == nil) then
                        v691 = 3;
                        continue;
                    end;

                    v691 = 2;
                    continue;
                elseif v691 == 2 then
                    v691 = -1;

                    if p686.PlayAt + MF.BandAt < p687 then
                        if v689 <= C.Dropout.Quiet then
                            local v693 = p686.BeatOfMixer(p687 - 2 * p686.Block);

                            if v.QuietSince == nil then
                                v.QuietSince = p687;
                                v.Missed = 0;
                                v.QuietX = v693;
                            end;

                            local math_max_ret = math.max(v.QuietX, v693 - 0.1 / p686.Spb);
                            local v694 = v;

                            while v694.Due[v694.DueAt] and v694.Due[v694.DueAt].To <= math_max_ret do
                                v694.DueAt = v694.DueAt + 1;
                            end;

                            v694.Missed = v694.Missed + u7.SoundingIn(v694.Due, math_max_ret, v693, v694.DueAt) * p686.Spb;
                            v694.QuietX = v693;

                            if u7.Dropout(p687 - v694.QuietSince, v694.Missed + 1e-6, C.Dropout) then
                                fallbackFile(p686, p685, v694, "dropout", "silent", "Q");
                            end;
                        else
                            v.QuietSince = nil;
                        end;
                    end;

                    v691 = 4;
                    continue;
                elseif v691 == 3 then
                    v691 = -1;
                    local CatchUp = C.CatchUp;
                    local TimePosition = v688.TimePosition;
                    local v695, v696;

                    if type(TimePosition) == "number" then
                        v695, v696 = u7.Behind(v.Heads, p687, u8.TpLate(p687, p686.PlayAt, TimePosition, 0, 1), CatchUp.Win, CatchUp.Least);
                    else
                        v696 = nil;
                        v695 = nil;
                    end;

                    if not v695 then
                        v691 = 2;
                        continue;
                    end;

                    v.Place = v.Place or { v695, v696 };
                    local v697 = u7.Shift(v695, v696, v.Place[1], v.Place[2]);

                    if math.abs(v697) <= C.SlipMax then
                        local v698 = u7.CatchUp(v697, v.Speed, CatchUp);

                        if v698 ~= v.Speed then
                            if v698 ~= 1 then
                                if p687 - p686.CaughtUp.At > 1 then
                                    local CaughtUp = p686.CaughtUp;
                                    CaughtUp.N = CaughtUp.N + 1;
                                end;

                                p686.CaughtUp.At = p687;
                            end;

                            v.Speed = v698;
                            v688.PlaybackSpeed = v698;
                        end;

                        if v698 ~= 1 then
                            local CaughtUp = p686.CaughtUp;
                            local Most = p686.CaughtUp.Most;
                            local math_abs_ret = math.abs(v697);
                            CaughtUp.Most = math.max(Most, math_abs_ret);
                        end;

                        v691 = 2;
                        continue;
                    end;

                    local v699;

                    if v.QuietSince == nil then
                        v699 = false;
                    else
                        v699 = p687 - v.QuietSince > 0.2;
                    end;

                    fallbackFile(p686, p685, v, string.format("its playhead slipped %+d ms", (math.round(v697 * 1000))), v699 and "silent" or nil, "S");
                    v691 = 4;
                    continue;
                elseif v691 == 4 then
                    v691 = -1;
                    v691 = 6;
                    continue;
                elseif v691 == 5 then
                    v691 = -1;
                    fallbackFile(p686, p685, v, "stopped playing", "silent", "U");
                    v691 = 6;
                    continue;
                elseif v691 == 6 then
                    v691 = -1;
                    v691 = 8;
                    continue;
                elseif v691 == 7 then
                    v691 = -1;
                    fallbackFile(p686, p685, v, "unloaded", "silent", "U");
                    v691 = 8;
                    continue;
                elseif v691 == 8 then
                    v691 = -1;
                    v691 = 10;
                    continue;
                elseif v691 == 9 then
                    v691 = -1;
                    v.StartDone = true;

                    if (v.Unheard or 0) > 0 then
                        fallbackFile(p686, p685, v, "its start was not heard", "silent", "Q");
                    elseif v688.IsReady == false then
                        fallbackFile(p686, p685, v, "unloaded", "silent", "U");
                    else
                        if p686.PlayAt + 0.3 >= p687 or (p687 >= p686.PlayAt + p686.EndFile - 0.2 or v688.IsPlaying ~= false) then
                            v.Idle = nil;
                            v691 = 1;
                            continue;
                        end;

                        v.Idle = v.Idle or p687;

                        if p687 - v.Idle < 0.5 then
                            v691 = 1;
                            continue;
                        end;

                        fallbackFile(p686, p685, v, "stopped playing", "silent", "U");
                    end;

                    v691 = 10;
                    continue;
                elseif v691 == 10 then
                    v691 = -1;
                    v691 = 12;
                    continue;
                elseif v691 == 11 then
                    v691 = -1;
                    local v700, v701 = u8.Late(v690, p686.PlayAt + Preamble.From);
                    v.StartDone = true;
                    v.Late = v700;

                    if math.abs(v700) > math.max(C.StartTol, v701 + 0.02) then
                        fallbackFile(p686, p685, v, string.format("started %+d ms off", (math.round(v700 * 1000))), nil, "S");
                    elseif v688.IsReady == false then
                        fallbackFile(p686, p685, v, "unloaded", "silent", "U");
                    else
                        if p686.PlayAt + 0.3 >= p687 or (p687 >= p686.PlayAt + p686.EndFile - 0.2 or v688.IsPlaying ~= false) then
                            v.Idle = nil;
                            v691 = 1;
                            continue;
                        end;

                        v.Idle = v.Idle or p687;

                        if p687 - v.Idle < 0.5 then
                            v691 = 1;
                            continue;
                        end;

                        fallbackFile(p686, p685, v, "stopped playing", "silent", "U");
                    end;

                    v691 = 12;
                    continue;
                elseif v691 == 12 then
                    v691 = -1;
                    v691 = 14;
                    continue;
                elseif v691 == 13 then
                    v691 = -1;

                    if v688.IsReady == false then
                        fallbackFile(p686, p685, v, "unloaded", "silent", "U");
                    else
                        if p686.PlayAt + 0.3 >= p687 or (p687 >= p686.PlayAt + p686.EndFile - 0.2 or v688.IsPlaying ~= false) then
                            v.Idle = nil;
                            v691 = 1;
                            continue;
                        end;

                        v.Idle = v.Idle or p687;

                        if p687 - v.Idle < 0.5 then
                            v691 = 1;
                            continue;
                        end;

                        fallbackFile(p686, p685, v, "stopped playing", "silent", "U");
                    end;

                    v691 = 14;
                    continue;
                elseif v691 == 14 then
                    v691 = -1;
                    break;
                else
                    break;
                end;
            end;
        end;
    end;

    local v702;

    if type(p685.Clock.Drift) == "table" then
        v702 = p685.Clock.Drift.Snaps;
    else
        v702 = nil;
    end;

    if type(v702) == "number" and (p686.Snaps0 or v702) < v702 then
        fallbackAll(p686, p685, "clock snap", nil, "D");

        return;
    end;

    if p687 - (p686.DriftAt or (-1 / 0)) < C.DriftEvery then
        return;
    end;

    p686.DriftAt = p687;
    local v703 = offsetMedian(p685, 2);
    local v704;

    if v703 and p686.Offset0 then
        v704 = v703 - p686.Offset0;
    else
        v704 = nil;
    end;

    if v704 then
        local DriftMax = p686.DriftMax;
        local math_abs_ret = math.abs(v704);
        p686.DriftMax = math.max(DriftMax, math_abs_ret);

        if math.abs(v704) > C.DriftMax then
            fallbackAll(p686, p685, string.format("drift %+d ms", (math.round(v704 * 1000))), nil, "D");
        end;
    end;
end;

local function toneStep(p705, p706, p707) -- Line: 2319
    -- upvalues: read (copy), u8 (copy), u18 (copy), fallbackAll (copy)
    local ToneJob = p706.ToneJob;
    local Preamble = p706.MF.Preamble;

    if not (ToneJob and (not ToneJob.M or p707 > ToneJob.M)) or p707 - 2 * p706.Block < p706.PlayAt + Preamble.From then
        return;
    end;

    ToneJob.M = p707;

    if p707 <= p706.PlayAt + Preamble.To then
        ToneJob.Reads = ToneJob.Reads + 1;

        for _, v in ToneJob.Files do
            local v708 = v;

            for i, v2 in v.Ans do
                local v709 = read(v2.GetSpectrum, v2);
                local v710 = v708.Sums[i] or {};
                local v711 = i;

                for i2 = 1, type(v709) == "table" and #v709 or 0 do
                    v710[i2] = (v710[i2] or 0) + v709[i2];
                    local _ = i2;
                end;

                v708.Sums[v711] = v710;
                local PeakLevel = v2.PeakLevel;
                local Peaks = v708.Peaks;
                local v712 = v708.Peaks[v711] or 0;
                local v713 = type(PeakLevel) ~= "number" and 0 or PeakLevel;
                Peaks[v711] = math.max(v712, v713);
            end;
        end;
    end;

    if (ToneJob.Reads < 3 or p706.JudgeAt > p707) and p707 <= p706.PlayAt + Preamble.To then
        return;
    end;

    p706.ToneJob = nil;
    local ToneCheck = p706.C.ToneCheck;
    local v714 = 0;
    local v715 = nil;

    for _, v in ToneJob.Files do
        local v716 = v;

        for i, v2 in v.Sums do
            local v717;

            if (v716.Peaks[i] or 0) >= u8.Id.Hear then
                v717 = u8.DominantHz(v2, 24000, ToneCheck.Lo, ToneCheck.Hi);
            else
                v717 = nil;
            end;

            local v718 = i;

            for i2, v3 in not v717 and {} or v716.Want do
                local v719 = u8.Semis(v717, v3);

                if math.abs(v719) <= u8.Id.Semis then
                    if i2 == v718 then
                        v714 = v714 + 1;
                    else
                        v715 = v715 or string.format("%s %s has %s\'s tone", v716.F.Name, v718, i2);
                    end;
                end;
            end;
        end;

        pcall(u18.L.DropTones, u18.L, v716.F);
    end;

    u18.Tones = v715 and "mixed" or (v714 > 0 and "ok" or "unclear");
    local v720;

    if v715 then
        v720 = "mixed up: " .. v715;
    else
        v720 = u18.Tones;
    end;

    p706.Tones = v720;

    if v715 then
        fallbackAll(p706, p705, "this device mixes a file\'s two sides up", "silent", "P");
    end;
end;

local function givenUpTo(p721, p722, p723, p724, p725) -- Line: 2374
    -- upvalues: snapFrom (copy), liveWhy (copy), u7 (copy)
    local v726 = p721.Chairs[p723];
    local v727 = p722.Plan and p722.Plan.Parts[p723];
    local v728 = p722.Cursor and p722.Cursor[p723];

    if v726.Covered and v726.Rests then
        local v729;

        if v726 then
            v729 = p721.Files[v726.File];
        else
            v729 = v726;
        end;

        local v730;

        if v729 == nil then
            v730 = false;
        else
            v730 = v729.State == "Playing";
        end;

        if v730 and (v727 and type(v728) == "number") then
            local Events = v727.Events;
            local v731 = p721.C.HeardMin / p721.Spb;
            local v732 = snapFrom(p721, v726, p721.ANow, p721.C.LeadLook / p721.Spb);
            local v733, v734;

            if p723 == p722.MyChair then
                v733 = p722.Chart;
                v734 = v728;
            else
                v734 = v728;
                v733 = nil;
            end;

            while Events[v734] and Events[v734].b < v732 do
                local v735 = Events[v734];
                local v736 = v733 and (v733.Group[v735.i] or 0) or 0;

                if liveWhy(v726, v735) or v736 > 0 and not p722.StandIn[v736] or (p725 and p722:InSilent(p723, v735.b) or u7.GateMin(p724, v735.b, v735.b + v731, p721.GB, p721.RB) < 0.999) then
                    while v728 < v734 and (Events[v734 - 1].b >= p721.ANow and Events[v734].b - Events[v734 - 1].b < p721.GB + p721.RB + v731) do
                        v734 = v734 - 1;
                    end;

                    return math.max(p721.ANow, Events[v734].b), v734, Events[v734].b;
                end;

                v734 = v734 + 1;
            end;

            return v732, v734, v732;
        end;
    end;

    return p721.ANow, v728, (-1 / 0);
end;

local function playingStep(p737, p738, p739, p740, p741, p742) -- Line: 2397
    -- upvalues: finish (copy), u8 (copy), read (copy), warnOnce (copy), fallbackAll (copy), detach (copy), givenUpTo (copy), closedList (copy), joinFrom (copy), u7 (copy), u18 (copy), attach (copy), u5 (copy), floorOf (copy), castUpdate (copy), leadStep (copy), healthStep (copy), toneStep (copy), ownStep (copy), writeFaders (copy)
    local Conductor = p740.Conductor;
    local Clock = p737.Clock;

    if p741 == nil then
        p739.NoMixer = p739.NoMixer or p742;

        if p742 - p739.NoMixer > p738.SilentStop then
            finish(p737, p739, "no mixer clock");
        end;

        return;
    end;

    p739.NoMixer = nil;
    p739.M = p741;
    local v743 = p741 + u8.ThawLead(p737.AE.MixTest.Warm, true);
    p739.Te = v743;
    local v744 = p739.BeatOfMixer(p741);
    local v745 = p739.BeatOfMixer(v743);
    p739.XNow = v744;
    p739.XTe = v745;
    p739.ANow = p739.XTe + p739.GB + p739.RB;
    local v746 = read(Clock.ServerNow);
    local v747;

    if type(v746) == "number" then
        v747 = v746 - p739.Session.StartTime;
    else
        v747 = nil;
    end;

    p739.SongT = v747;
    local v748;

    if p739.StepAt then
        v748 = p742 - p739.StepAt;
        table.insert(p739.Frames, v748);

        if #p739.Frames > 20000 then
            table.remove(p739.Frames, 1);
        end;
    else
        v748 = 0.016666666666666666;
    end;

    p739.StepAt = p742;
    p739.Dt = v748;
    local math_clamp_ret = math.clamp(v748, 0, 0.1);
    p739.Long = math.max(math_clamp_ret, p739.Long * 0.97);
    p739.Early = math.clamp(p739.Long + p739.Block - p738.Guard, 0, 0.065) / p739.Spb;
    p739.ANext = p739.ANow + (math.clamp(v748, 0, 0.1) + (p739.Block or u8.Block)) / p739.Spb;

    if p739.HookError then
        local HookError = p739.HookError;
        p739.HookError = nil;
        warnOnce("hook", "a hook failed; the band plays live from here:", HookError);
        fallbackAll(p739, p737, "a hook failed", "hooks", "E");
    end;

    local v749 = read(p737.AE.BandLead);
    local v750 = p739.BeatOfMixer(p741 + (type(v749) ~= "number" and 0.3 or v749) + p739.C.FloorMargin);

    if Conductor == p739.Cond then
        if p739.Attached and Conductor.Cover ~= p739.Hooks.Cover then
            fallbackAll(p739, p737, "the conductor dropped the hooks", "hooks", "E");
        end;
    else
        local OwnNow = p739.OwnNow;

        if p739.Cond then
            detach(p739, p739.Cond);
        end;

        p739.OwnNow = p740.Chair;

        for _, v in p739.Chairs do
            v.Skip = nil;
            v.OwnTo = nil;
        end;

        local Own = p739.Own;

        if Own and not Own.Permanent then
            local _ = p739.Own;
            local v751, v752, v753 = givenUpTo(p739, Conductor, p739.OwnChair, closedList(p739, p739.Chairs[p739.OwnChair], true), true);

            if OwnNow == p740.Chair then
                Conductor.Cursor[p739.OwnChair] = v752;
            else
                local CoverFrom = p739.Chairs[p739.OwnChair].CoverFrom;
                p739.Chairs[p739.OwnChair].OwnTo = v753;
                Own.CoverFrom = CoverFrom;
            end;

            Own.Permanent = true;
            Own.CloseX = v751;
            p739.OwnLive = "restarted mid-song";
        end;

        if OwnNow ~= p740.Chair then
            if OwnNow then
                OwnNow = p739.Chairs[OwnNow];
            end;

            local v754 = p740.Chair and p739.Chairs[p740.Chair];

            if OwnNow and (OwnNow.Covered and (OwnNow.Rests and not OwnNow.Sec)) then
                local CoverFrom = OwnNow.CoverFrom;
                local v755 = joinFrom(p739, OwnNow, math.max(v750, OwnNow.OwnTo or (-1 / 0)), p739.C.LookBars * (Conductor.Plan and (Conductor.Plan.Meter or 4) or 4));
                OwnNow.CoverFrom = math.max(CoverFrom, v755);

                if OwnNow.CloseX then
                    OwnNow.CloseX = nil;

                    if OwnNow.SatLive then
                        OwnNow.LiveFrom = (1 / 0);
                        OwnNow.SatLive = nil;
                    end;
                end;
            end;

            if v754 and not v754.Sec then
                local v756, v757 = givenUpTo(p739, Conductor, p740.Chair, closedList(p739, v754, false), false);

                if Conductor.Cursor then
                    Conductor.Cursor[p740.Chair] = v757;
                end;

                v754.SatLive = v754.LiveFrom == (1 / 0) and true or nil;
                v754.LiveFrom = math.min(v754.LiveFrom, v756);
                v754.CloseX = v756;
            end;

            if v754 then
                v754 = v754.Sec;
            end;

            local v758;

            if v754 and (v754.Covered and v754.LiveFrom == (1 / 0)) then
                v758 = v754.Id;
            else
                v758 = nil;
            end;

            table.insert(p739.Moves, u7.Moved(p740.Chair, v758));
            u18.Status = "Playing " .. p739.Title .. " from its files." .. (not v758 and "" or " Your notes play live on top of the " .. v758 .. " file.");
            u18.Dirty = true;
        end;

        p739.Gen = p739.Gen + 1;
        attach(p739, Conductor);
    end;

    local v759 = Conductor.Silent == true and true or Conductor.Through == true;
    p739.Through = Conductor.Through == true;

    if v759 then
        p739.QuietFrom = p739.QuietFrom or p742;
        p739.Quiet = true;
        local v760;

        if Conductor.Silent == true and (type(Conductor.HushUntil) == "number" and type(v746) == "number") then
            v760 = v746 < Conductor.HushUntil;
        else
            v760 = false;
        end;

        if p742 - p739.QuietFrom > p738.SilentStop and (not v760 or p742 - p739.QuietFrom > (u5.Duet and u5.Duet.HushHold or 20)) then
            finish(p737, p739, "the band went silent here");

            return;
        end;
    elseif p739.Quiet then
        p739.Quiet = false;
        p739.QuietFrom = nil;

        for i, v in p739.Channels do
            if v.Rests then
                local CoverFrom = v.CoverFrom;
                local v761 = joinFrom(p739, v, floorOf(p739, i, v750), p739.C.LookBars * (Conductor.Plan and (Conductor.Plan.Meter or 4) or 4));
                v.CoverFrom = math.max(CoverFrom, v761);
            end;
        end;

        p739.Gen = p739.Gen + 1;
    end;

    if Conductor.Plan and Conductor.Plan.Assignments ~= p739.Assign then
        castUpdate(p739, p737, Conductor, v750);
    end;

    leadStep(p737, p739, p740, p741, v750);
    healthStep(p737, p739, p741);
    toneStep(p737, p739, p741);
    ownStep(p737, p739, Conductor, v743);
    writeFaders(p737, p739, Conductor, v743);
    local v762 = false;

    for _, v in p739.Files do
        if v.State == "Fallen" and v.FadeX and p739.XTe > (v.StopX or v.FadeX) - p739.GB + 1e-6 then
            v.State = "Stopped";
            local Player = v.F.Player;

            if v.PlayId ~= nil and (p741 == nil or (p739.PlayAt == nil or p741 < p739.PlayAt + 0.1)) then
                pcall(Player.Cancel, Player, v.PlayId);
            end;

            pcall(Player.Stop, Player);
            local Lean = p737.AE.Lean;

            if type(Lean) == "table" then
                Lean.Fixed = math.max(0, (Lean.Fixed or 0) - p738.VoicesPerFile);
            end;
        end;

        v762 = v762 or v.State == "Playing";
    end;

    if p738.GapRest and (v762 and not (p739.Handover or (v759 or (p739.PlayAt + p739.MF.BandAt > p741 or p741 >= p739.PlayAt + p739.EndFile)))) then
        local Health = p737.AE.MixTest.Health;

        if type(Health) == "table" and type(Health.QuietUntil) == "number" then
            Health.QuietUntil = math.max(Health.QuietUntil, p741 + 0.1);
        end;
    end;

    if p739.Mem.Mid == nil and p739.PlayAt + p739.EndFile / 2 < p741 then
        p739.Mem.Mid = read(p737.TotalMb);
    end;

    if p739.PlayAt + p739.EndFile + 0.05 < p741 then
        finish(p737, p739, "played");
    end;
end;

local function endingStep(p763, p764, p765) -- Line: 2560
    -- upvalues: writeFaders (copy), u8 (copy), closeAll (copy)
    if p764.Cond and p764.Te then
        local Cond = p764.Cond;
        local v766 = (p765 or p764.M) + u8.ThawLead(p763.AE.MixTest.Warm, true);
        pcall(writeFaders, p763, p764, Cond, v766);
    end;

    if p765 == nil or p764.StopAt <= p765 then
        closeAll(p764);
    end;
end;

local function sample(p767, p768, p769) -- Line: 2570
    -- upvalues: u18 (copy)
    if p768 and (u18.LastM and u18.LastM < p768) then
        table.insert(u18.Steps, p768 - u18.LastM);

        if #u18.Steps > 120 then
            table.remove(u18.Steps, 1);
        end;
    end;

    u18.LastM = p768 or u18.LastM;
    local MixerOffset = p767.Clock.MixerOffset;

    if type(MixerOffset) == "number" then
        table.insert(u18.Offsets, { p769, MixerOffset });

        while u18.Offsets[1] and p769 - u18.Offsets[1][1] > 3 do
            table.remove(u18.Offsets, 1);
        end;
    end;
end;

local function songWanted(u770, u771, p772, p773, p774) -- Line: 2588
    -- upvalues: read (copy), u18 (copy), u7 (copy), uploaded (copy), u21 (ref), u20 (ref), u10 (copy)
    local v775 = u770.AE.Status and u770.AE.Status.State;

    if v775 ~= "Ready" and v775 ~= "Partial" then
        return nil;
    end;

    local v776 = read(u770.Snap);
    local v777 = type(v776) ~= "table" and {} or v776;
    local Ballot = v777.Ballot;
    local Band = v777.Band;

    if type(Ballot) ~= "table" then
        Ballot = nil;
    end;

    if Ballot and (u18.Vote == nil or u18.Vote.Id ~= Ballot.Id) then
        u18.Vote = {
            N = 0,
            Id = Ballot.Id,
            Songs = {}
        };
    end;

    local Song = u18.Song;

    if p772 then
        p772 = p772.Session;
    end;

    local v778;

    if Song == nil or (p772 == nil or Song.Id ~= p772.Id) then
        v778 = false;
    else
        v778 = Song.State == "Pending";
    end;

    if v778 then
        local v779 = read(u770.Clock.ServerNow);
        v778 = type(v779) ~= "number" and true or v779 < p772.StartTime + Song.MF.B0 * Song.MF.SecPerBeat;
    end;

    local Local = u770.Gameplay.Local;
    local Target = u7.Target;
    local v780 = {
        Mode = p773,
        Busy = p774,
        Phase = v777.Phase,
        TimeLeft = read(u770.TimeLeft),
        Players = read(u770.Players),
        Ballot = Ballot
    };
    local v781;

    if v777.Encore == nil and (type(Band) ~= "table" or Band.Encore == nil) then
        if p772 == nil then
            v781 = false;
        else
            v781 = p772.Featured ~= nil;
        end;
    else
        v781 = true;
    end;

    v780.Encore = v781;
    v780.Session = p772;
    v780.SessionWaits = v778;
    local v782;

    if Song == nil then
        v782 = false;
    else
        v782 = Song.State == "Playing" and true or Song.State == "Ending";
    end;

    v780.InSong = v782;

    if Local then
        Local = Local.Kind;
    end;

    v780.LocalKind = Local;
    v780.LeaderAt = u771.LeaderAt;
    v780.LeaderLoads = u18.Vote and u18.Vote.N or 0;
    v780.LeaderMax = u771.LeaderMax;
    local v783;

    if u18.L.Set then
        v783 = u18.L.Set.SongId;
    else
        v783 = u18.Vote and u18.Vote.Last;
    end;

    v780.Loading = v783;

    function v780.Has(p784) -- Line: 2614
        -- upvalues: uploaded (ref), u770 (copy), u771 (copy), u21 (ref), u18 (ref), u7 (ref), u20 (ref), u10 (ref)
        local v785;

        if u21 then
            v785 = u21.Songs[p784];
        elseif p784 == nil then
            v785 = nil;
        else
            local v786 = u18.Rows[p784];

            if v786 == nil then
                v786 = u7.Unpack(u20 or u10, p784) or false;
                u18.Rows[p784] = v786;
            end;

            v785 = v786 or nil;
        end;

        return uploaded(u770, u771, v785);
    end;

    local v787 = Target(v780);

    if v787 and (not v778 and (Ballot and (Ballot.Winner == nil and not u18.Vote.Songs[v787]))) then
        local Vote = u18.Vote;
        u18.Vote.Songs[v787] = true;
        Vote.Last = v787;
        local Vote2 = u18.Vote;
        Vote2.N = Vote2.N + 1;
    end;

    return v787;
end;

local function step(p788) -- Line: 2625
    -- upvalues: u19 (ref), u18 (copy), realEnv (copy), readConfig (copy), sample (copy), modeNow (copy), u12 (copy), skip (copy), finish (copy), newSong (copy), songWanted (copy), read (copy), u21 (ref), u7 (copy), u20 (ref), u10 (copy), pendingStep (copy), playingStep (copy), endingStep (copy), fireSignal (copy)
    local v789;

    if u19 then
        v789 = u19;
    else
        u18.Env = u18.Env or realEnv();
        v789 = u18.Env;
    end;

    u18.C = u18.C or readConfig();
    local C = u18.C;
    local v790 = v789.Now();
    local v791 = v789.Mixer();
    sample(v789, v791, v790);
    local L = u18.L;
    local v792 = modeNow(v789, C);
    local v793;

    if type(u18.Busy) == "function" then
        local v794;
        v793, v794 = pcall(u18.Busy);

        if v793 then
            v793 = v794 == true;
        end;
    else
        v793 = false;
    end;

    local Song = u18.Song;

    if v792 == "Off" and not (Song and (Song.State == "Playing" or Song.State == "Ending")) then
        u12.Stop("the switch is Off", true);

        return;
    end;

    local v795;

    if p788 then
        v795 = p788.Session;
    else
        v795 = p788;
    end;

    if Song and (Song.State ~= "Done" and (v795 == nil or (v795.Id ~= Song.Id or p788.Stopped))) then
        local v796 = v795 == nil and "the show ended" or (p788.Stopped and "the show stopped" or "the show changed");

        if Song.State == "Pending" then
            skip(v789, Song, v796 .. " before its start");
        elseif Song.State == "Playing" then
            finish(v789, Song, v796);
        end;
    end;

    if v795 and not (p788.Stopped or Song ~= nil and (Song.State ~= "Done" or Song.Id == v795.Id)) then
        Song = newSong(v789, C, p788, v792);
        u18.Song = Song;
    end;

    local v797 = songWanted(v789, C, p788, v792, v793);

    if v793 and L.Set then
        L:Drop(L.Set);
    end;

    if v797 and (L.Level ~= "Rest" and (L.Set == nil or L.Set.SongId ~= v797)) then
        u18.MemBefore = read(v789.TotalMb);
    end;

    local v798;

    if v797 then
        if u21 then
            v798 = u21.Songs[v797];
        elseif v797 == nil then
            v798 = nil;
        else
            local v799 = u18.Rows[v797];

            if v799 == nil then
                v799 = u7.Unpack(u20 or u10, v797) or false;
                u18.Rows[v797] = v799;
            end;

            v798 = v799 or nil;
        end;
    else
        v798 = v797;
    end;

    L:Want(v797, v798, v790);
    L:Step(v790);
    local v800 = not L.Set and 0 or 10 * L.Set.N;

    for _, v in L.Set and L.Set.Files or {} do
        local v801;

        if v.ReadyS == nil then
            v801 = false;
        else
            v801 = v.Player.IsReady == true;
        end;

        v800 = v800 + (v801 and 1 or 0);
    end;

    if v800 ~= u18.Seen then
        u18.Seen = v800;
        u18.Dirty = true;
    end;

    if Song and (Song.State == "Playing" and v793) then
        finish(v789, Song, "the track test started");
    end;

    if Song and Song.State == "Pending" then
        pendingStep(v789, C, Song, p788, v791, v790);
    elseif Song and Song.State == "Playing" then
        playingStep(v789, C, Song, p788, v791, v790);
    end;

    if Song and Song.State == "Ending" then
        endingStep(v789, Song, v791);
    end;

    if u18.Dirty and v790 - u18.FireAt >= 1 then
        u18.Dirty = false;
        u18.FireAt = v790;
        task.defer(fireSignal);
    end;
end;

function u12.Step(p802) -- Line: 2691
    -- upvalues: u18 (copy), step (copy), warnOnce (copy), fallbackAll (copy), u19 (ref), realEnv (copy), finish (copy), closeAll (copy), report (copy), skip (copy)
    if not u18.Started then
        return;
    end;

    local success, result = pcall(step, p802);

    if not success then
        warnOnce("step", "a frame failed; the band plays live from here:", (string.gsub(tostring(result), "Players%.[%w_]+", "Players.Player")));
        local Song = u18.Song;

        if Song and Song.State == "Playing" then
            Song.Closing = true;
            pcall(function() -- Line: 2702
                -- upvalues: fallbackAll (ref), Song (copy), u19 (ref), u18 (ref), realEnv (ref)
                local v803;

                if u19 then
                    v803 = u19;
                else
                    u18.Env = u18.Env or realEnv();
                    v803 = u18.Env;
                end;

                fallbackAll(Song, v803, "an error", "hooks", "E");
            end);
            pcall(function() -- Line: 2705
                -- upvalues: finish (ref), u19 (ref), u18 (ref), realEnv (ref), Song (copy)
                local v804;

                if u19 then
                    v804 = u19;
                else
                    u18.Env = u18.Env or realEnv();
                    v804 = u18.Env;
                end;

                finish(v804, Song, "an error");
            end);
            pcall(closeAll, Song);
            pcall(function() -- Line: 2710
                -- upvalues: u19 (ref), u18 (ref), realEnv (ref)
                local v805;

                if u19 then
                    v805 = u19;
                else
                    u18.Env = u18.Env or realEnv();
                    v805 = u18.Env;
                end;

                v805.AE.Lean.Fixed = 0;
            end);

            if not Song.Reported then
                pcall(function() -- Line: 2714
                    -- upvalues: Song (copy), report (ref), u19 (ref), u18 (ref), realEnv (ref)
                    local v806 = Song;
                    v806.Fault = v806.Fault or "E";
                    local v807;

                    if u19 then
                        v807 = u19;
                    else
                        u18.Env = u18.Env or realEnv();
                        v807 = u18.Env;
                    end;

                    report(v807, Song, Song.Title .. ": an error; the band plays live from here.");
                end);
            end;
        else
            if Song and Song.State == "Ending" then
                pcall(closeAll, Song);

                return;
            end;

            if Song and Song.State == "Pending" then
                pcall(function() -- Line: 2723
                    -- upvalues: u19 (ref), u18 (ref), realEnv (ref), skip (ref), Song (copy)
                    local v808;

                    if u19 then
                        v808 = u19;
                    else
                        u18.Env = u18.Env or realEnv();
                        v808 = u18.Env;
                    end;

                    if type(v808.AE.Lean) == "table" then
                        v808.AE.Lean.Fixed = 0;
                    end;

                    skip(v808, Song, "an error", "E");
                end);
            end;
        end;
    end;
end;

local function start() -- Line: 2736
    -- upvalues: u19 (ref), u18 (copy), realEnv (copy), readConfig (copy), u13 (copy), u11 (copy), u7 (copy), u12 (copy), warnOnce (copy)
    local success, result = pcall(function() -- Line: 2737
        -- upvalues: u19 (ref), u18 (ref), realEnv (ref), readConfig (ref), u13 (ref), u11 (ref), u7 (ref), u12 (ref)
        local v809;

        if u19 then
            v809 = u19;
        else
            u18.Env = u18.Env or realEnv();
            v809 = u18.Env;
        end;

        u18.C = u18.C or readConfig();
        local C = u18.C;
        local JBS_Tracks = v809.SoundService:FindFirstChild("JBS_Tracks");

        if JBS_Tracks then
            local Live = v809.Gameplay.Live;
            local v810;

            if type(Live) == "table" then
                v810 = Live.Conductor or nil;
            else
                v810 = nil;
            end;

            for _, v in type(v810) ~= "table" and {} or u13 do
                v810[v] = nil;
            end;

            if type(v809.AE.Lean) == "table" then
                v809.AE.Lean.Fixed = 0;
            end;

            pcall(JBS_Tracks.Destroy, JBS_Tracks);
            pcall(v809.ClearSpeakers);
        end;

        u18.L = u11.New(v809, C);
        u18.St = u18.St or u7.LoadLevel(nil, {
            Pick = true
        }, C.GiveUp);
        u18.L.Level = u18.St.Level;
        u18.Started = true;
        v809.Gameplay.PreStep = u12.Step;
    end);

    if not success then
        u18.Started = false;
        warnOnce("start", "didn\'t start; the band plays live:", (string.gsub(tostring(result), "Players%.[%w_]+", "Players.Player")));
    end;

    u18.Dirty = true;
end;

local function wake() -- Line: 2766
    -- upvalues: u18 (copy), modeNow (copy), u19 (ref), realEnv (copy), readConfig (copy), start (copy), warnOnce (copy)
    if u18.Started then
        return;
    end;

    local success, result = pcall(function() -- Line: 2770
        -- upvalues: modeNow (ref), u19 (ref), u18 (ref), realEnv (ref), readConfig (ref)
        local v811;

        if u19 then
            v811 = u19;
        else
            u18.Env = u18.Env or realEnv();
            v811 = u18.Env;
        end;

        u18.C = u18.C or readConfig();

        return modeNow(v811, u18.C);
    end);

    if success and result ~= "Off" then
        start();

        return;
    end;

    if not success then
        warnOnce("start", "didn\'t start; the band plays live:", (string.gsub(tostring(result), "Players%.[%w_]+", "Players.Player")));
    end;
end;

function u12.Boot(p812) -- Line: 2781
    -- upvalues: u18 (copy), wake (copy), u19 (ref), realEnv (copy), readConfig (copy)
    if type(p812) ~= "table" then
        p812 = u18.Core;
    end;

    u18.Core = p812;
    wake();
    pcall(function() -- Line: 2784
        -- upvalues: u19 (ref), u18 (ref), realEnv (ref), readConfig (ref), wake (ref)
        local v813;

        if u19 then
            v813 = u19;
        else
            u18.Env = u18.Env or realEnv();
            v813 = u18.Env;
        end;

        if v813.Studio and (v813.OnAttr and not u18.Watched) then
            u18.Watched = true;
            local OnAttr = v813.OnAttr;
            u18.C = u18.C or readConfig();
            OnAttr(u18.C.ModeAttribute, wake);
        end;
    end);

    return u18.Started;
end;

function u12.SetBusy(p814) -- Line: 2795
    -- upvalues: u18 (copy)
    u18.Busy = p814;
end;

function u12.Stop(u815, p816) -- Line: 2801
    -- upvalues: u18 (copy), u19 (ref), realEnv (copy), u12 (copy), detach (copy), finish (copy), closeAll (copy), fireNow (copy)
    if not u18.Started then
        return;
    end;

    pcall(function() -- Line: 2805
        -- upvalues: u19 (ref), u18 (ref), realEnv (ref), u12 (ref), detach (ref), finish (ref), u815 (copy), closeAll (ref)
        local v817;

        if u19 then
            v817 = u19;
        else
            u18.Env = u18.Env or realEnv();
            v817 = u18.Env;
        end;

        if v817.Gameplay.PreStep == u12.Step then
            v817.Gameplay.PreStep = nil;
        end;

        u18.Started = false;
        local Song = u18.Song;

        if Song and (Song.Cond and Song.Hooks) then
            detach(Song, Song.Cond);
        end;

        if Song and Song.State == "Playing" then
            pcall(finish, v817, Song, u815 or "stopped");
        end;

        if Song and (Song.State == "Playing" or Song.State == "Ending") then
            closeAll(Song);
        elseif Song and Song.State == "Pending" then
            Song.State = "Done";
            Song.Why = u815;
        end;

        if type(v817.AE.Lean) == "table" then
            v817.AE.Lean.Fixed = 0;
        end;

        u18.L:StopAll();
        u18.L = nil;
        pcall(v817.ClearSpeakers);
    end);

    if p816 then
        task.defer(fireNow);

        return;
    end;

    u18.Dirty = false;
    local v818;

    if u19 or u18.Env then
        local v819;

        if u19 then
            v819 = u19;
        else
            u18.Env = u18.Env or realEnv();
            v819 = u18.Env;
        end;

        v818 = v819.Now();
    else
        v818 = os.clock();
    end;

    u18.FireAt = v818;
    pcall(u12.Changed.Fire, u12.Changed);
end;

function u12.SetMode(p820) -- Line: 2838
    -- upvalues: u7 (copy), u18 (copy), readConfig (copy), wake (copy), u19 (ref), realEnv (copy), u12 (copy)
    if not u7.Modes[p820] then
        return false;
    end;

    u18.Picked = p820;
    local LoadLevel = u7.LoadLevel;
    local St = u18.St;
    u18.C = u18.C or readConfig();
    u18.St = LoadLevel(St, {
        Pick = true
    }, u18.C.GiveUp);

    if u18.L then
        u18.L.Level = u18.St.Level;
    end;

    wake();
    u18.Dirty = false;
    local v821;

    if u19 or u18.Env then
        local v822;

        if u19 then
            v822 = u19;
        else
            u18.Env = u18.Env or realEnv();
            v822 = u18.Env;
        end;

        v821 = v822.Now();
    else
        v821 = os.clock();
    end;

    u18.FireAt = v821;
    pcall(u12.Changed.Fire, u12.Changed);

    return true;
end;

function u12.Mode() -- Line: 2852
    -- upvalues: modeNow (copy), u19 (ref), u18 (copy), realEnv (copy), readConfig (copy)
    local success, result = pcall(function() -- Line: 2853
        -- upvalues: modeNow (ref), u19 (ref), u18 (ref), realEnv (ref), readConfig (ref)
        local v823;

        if u19 then
            v823 = u19;
        else
            u18.Env = u18.Env or realEnv();
            v823 = u18.Env;
        end;

        u18.C = u18.C or readConfig();

        return modeNow(v823, u18.C);
    end);

    return not success and "Off" or result;
end;

local function songsWithFiles(p824, p825) -- Line: 2860
    -- upvalues: u18 (copy), u21 (ref), u20 (ref), u10 (copy), uploaded (copy), u7 (copy)
    if u18.Count == nil then
        local v826 = 0;

        for i in (u21 or (u20 or u10)).Songs do
            local v827;

            if u21 then
                v827 = u21.Songs[i];
            elseif i == nil then
                v827 = nil;
            else
                local v828 = u18.Rows[i];

                if v828 == nil then
                    v828 = u7.Unpack(u20 or u10, i) or false;
                    u18.Rows[i] = v828;
                end;

                v827 = v828 or nil;
            end;

            v826 = v826 + (uploaded(p824, p825, v827) and 1 or 0);
        end;

        u18.Count = v826;
    end;

    return u18.Count;
end;

function u12.View() -- Line: 2873
    -- upvalues: u18 (copy), u19 (ref), realEnv (copy), readConfig (copy), modeNow (copy), read (copy), songsWithFiles (copy)
    local u829 = {
        Mode = "Off",
        Device = "?",
        Songs = 0,
        Song = nil,
        Loaded = u18.Started,
        Default = u18.Picked == nil,
        Files = {
            Ready = 0,
            Of = 0
        },
        Status = u18.Status,
        Last = u18.Last
    };
    pcall(function() -- Line: 2875
        -- upvalues: u19 (ref), u18 (ref), realEnv (ref), readConfig (ref), u829 (copy), modeNow (ref), read (ref), songsWithFiles (ref)
        local v830;

        if u19 then
            v830 = u19;
        else
            u18.Env = u18.Env or realEnv();
            v830 = u18.Env;
        end;

        u18.C = u18.C or readConfig();
        local C = u18.C;
        u829.Mode = modeNow(v830, C);
        local v831 = read(v830.AE.DeviceTag);
        u829.Device = type(v831) ~= "string" and "?" or v831;
        u829.Songs = songsWithFiles(v830, C);
        local v832 = u18.L and u18.L.Set or u18.Song and u18.Song.Set;

        if v832 then
            local SongId = v832.SongId;
            local v833 = read(v830.Title, SongId);

            if type(v833) ~= "string" or v833 == "" then
                v833 = tostring(SongId);
            end;

            u829.Song = v833;
            u829.Files.Of = #v832.Song.Files;

            for _, v in v832.Files do
                local Files = u829.Files;
                local v834;

                if v.ReadyS == nil then
                    v834 = false;
                else
                    v834 = v.Player.IsReady == true;
                end;

                Files.Ready = Files.Ready + ((v834 or v.Loaded and (not v.Played and v.Asks <= 1)) and 1 or 0);
            end;
        end;

        if u18.Song and (u18.Song.State == "Playing" or u18.Song.State == "Ending") then
            u829.Status = u18.Status;

            return;
        end;

        if u18.Tones == "mixed" then
            u829.Status = "This device mixes a file\'s two sides up, so the band plays live on this visit.";

            return;
        end;

        if u829.Mode == "Off" then
            u829.Status = "Off: the band plays live.";

            return;
        end;

        if u18.St and u18.St.Level == "Rest" then
            u829.Status = "The files came too late too often: none are loaded for some songs.";

            return;
        end;

        if u18.St and u18.St.Level == "One" then
            u829.Status = "The files came too late three songs in a row: one a song is loaded for now.";
        end;
    end);

    return u829;
end;

function u12.PanelRows(p835) -- Line: 2906
    -- upvalues: u7 (copy), u14 (copy)
    local v836 = p835 or {};
    local v837 = v836.Mode or "Off";
    local v838 = v836.Songs or 0;
    local v839 = v836.Files or {};
    local v840 = v838 == 0 and "No song has files yet" or (v838 == 1 and "1 song has files" or string.format("%d songs have files", v838));
    local string_format_ret = string.format("Now: %s%s on this %s. %s. ", u7.PanelWords(v837), v836.Default and " (the default)" or "", u14[v836.Device] or "device", v840);

    if v836.Song then
        string_format_ret = string_format_ret .. string.format("%s: %d of %d files ready. ", v836.Song, v839.Ready or 0, v839.Of or 0);
    end;

    return {
        Choices = {
            {
                Key = "Off",
                Text = "Off",
                On = v837 == "Off"
            },
            {
                Key = "Band",
                Text = "Band from tracks",
                On = v837 == "Band"
            },
            {
                Key = "BandOwn",
                Text = "Band + your part",
                On = v837 == "BandOwn"
            }
        },
        Info = { string_format_ret .. tostring(v836.Status or ""), not v836.Last and "Last song: none yet on this visit." or "Last song: " .. v836.Last }
    };
end;

u12._Test = {
    Env = function(p841) -- Line: 2928, Name: Env
        -- upvalues: u19 (ref)
        u19 = p841;
    end,

    Book = function(p842) -- Line: 2931, Name: Book
        -- upvalues: u20 (ref)
        u20 = p842;
    end,

    Songs = function(p843) -- Line: 2934, Name: Songs
        -- upvalues: u21 (ref)
        u21 = p843;
    end,

    Marks = function(p844) -- Line: 2937, Name: Marks
        -- upvalues: u18 (copy)
        u18.Marks = p844;
    end,

    Reset = function() -- Line: 2940, Name: Reset
        -- upvalues: u18 (copy)
        for i in u18.Warned do
            u18.Warned[i] = nil;
        end;

        u18.Env = nil;
        u18.C = nil;
        u18.Core = nil;
        u18.Started = false;
        u18.Busy = nil;
        u18.Picked = nil;
        u18.DefaultMode = nil;
        u18.Watched = false;
        u18.L = nil;
        u18.St = nil;
        u18.Rows = {};
        u18.Count = nil;
        u18.Vote = nil;
        u18.MemBefore = nil;
        u18.MemFirst = nil;
        u18.Tones = nil;
        u18.Songs = 0;
        u18.Seen = nil;
        u18.Song = nil;
        u18.Steps = {};
        u18.LastM = nil;
        u18.Offsets = {};
        u18.Last = nil;
        u18.Status = "Waiting for the next song.";
        u18.FireAt = (-1 / 0);
        u18.Dirty = false;
        u18.Marks = nil;
    end,

    State = function() -- Line: 2949, Name: State
        -- upvalues: u18 (copy)
        return u18;
    end,

    Config = function() -- Line: 2952, Name: Config
        -- upvalues: u18 (copy), readConfig (copy)
        u18.C = u18.C or readConfig();

        return u18.C;
    end
};

return u12;