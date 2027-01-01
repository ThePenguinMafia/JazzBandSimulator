-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local UITheme = require(Shared.UITheme);
local Signal = require(Shared.Signal);
local Net = require(Shared.Net);
local State = require(script_Parent.Core.State);
local Actions = require(script_Parent.Core.Actions);
local Settings = require(script_Parent.Core.Settings);
local Clock = require(script_Parent.Core.Clock);
local AudioEngine = require(script_Parent.Audio.AudioEngine);
local Input = require(script_Parent.Gameplay.Input);
local Gameplay = require(script_Parent.Gameplay.Gameplay);
local Camera = require(script_Parent.Gameplay.Camera);
local StageAnimator = require(script_Parent.Gameplay.StageAnimator);

local function step(p1, p2) -- Line: 25
    local success, result = pcall(p2);

    if not success then
        warn("[JBS] client start step failed:", p1, result);
    end;

    return success;
end;

local success, result = pcall(Clock.Start);

if not success then
    warn("[JBS] client start step failed:", "Clock", result);
end;

local success2, result2 = pcall(Input.Start);

if not success2 then
    warn("[JBS] client start step failed:", "Input", result2);
end;

local success3, result3 = pcall(AudioEngine.Start);

if not success3 then
    warn("[JBS] client start step failed:", "Audio", result3);
end;

local success4, result4 = pcall(State.Start);

if not success4 then
    warn("[JBS] client start step failed:", "State", result4);
end;

local success5, result5 = pcall(function() -- Line: 37
    -- upvalues: Settings (copy), State (copy), Actions (copy)
    Settings.Start(State, Actions);
end);

if not success5 then
    warn("[JBS] client start step failed:", "Settings", result5);
end;

local v3 = Settings.Get();

local function applySettings(p4, p5) -- Line: 50
    -- upvalues: AudioEngine (copy), Input (copy), Clock (copy), Settings (copy)
    if not p5 or p5.Volumes then
        for i, v in p4.Volumes do
            AudioEngine.SetVolume(i, v);
        end;
    end;

    if not p5 or (p5.AudioOffset or (p5.AudioOffsets or (p5.InputOffsets or (p5.VisualOffset or p5.VisualOffsets)))) then
        local v6 = Input.DeviceKind();
        Clock.AudioOffset = Settings.JudgeOffsetFor(v6) / 1000;
        Clock.VisualOffset = Settings.VisualOffsetFor(v6) / 1000;
    end;

    if not p5 or p5.Keys then
        Input.SetKeys(p4.Keys);
    end;

    if not p5 or (p5.PadLayout or (p5.PadImprov or (p5.PadKeys or p5.TriggerThreshold))) then
        Input.SetPad(p4);
    end;
end;

local function applyAudioOffset() -- Line: 45
    -- upvalues: Input (copy), Clock (copy), Settings (copy)
    local v7 = Input.DeviceKind();
    Clock.AudioOffset = Settings.JudgeOffsetFor(v7) / 1000;
    Clock.VisualOffset = Settings.VisualOffsetFor(v7) / 1000;
end;

for i, v in v3.Volumes do
    AudioEngine.SetVolume(i, v);
end;

local v8 = Input.DeviceKind();
Clock.AudioOffset = Settings.JudgeOffsetFor(v8) / 1000;
Clock.VisualOffset = Settings.VisualOffsetFor(v8) / 1000;
Input.SetKeys(v3.Keys);
Input.SetPad(v3);
Settings.Changed:Connect(applySettings);
Input.DeviceChanged:Connect(applyAudioOffset);
local success6, result6 = pcall(Gameplay.Start);

if not success6 then
    warn("[JBS] client start step failed:", "Gameplay", result6);
end;

local success7, result7 = pcall(function() -- Line: 72
    -- upvalues: script_Parent (copy), State (copy), Gameplay (copy)
    require(script_Parent.Audio.FirstSong).Start(State, Gameplay);
end);

if not success7 then
    warn("[JBS] client start step failed:", "FirstSong", result7);
end;

local SoloFollow = require(script_Parent.Gameplay.SoloFollow);
local success8, result8 = pcall(function() -- Line: 77
    -- upvalues: SoloFollow (copy), Gameplay (copy)
    SoloFollow.Start(Gameplay);
end);

if not success8 then
    warn("[JBS] client start step failed:", "SoloFollow", result8);
end;

local success9, result9 = pcall(function() -- Line: 80
    -- upvalues: Camera (copy), Gameplay (copy)
    Camera.Start(Gameplay);
end);

if not success9 then
    warn("[JBS] client start step failed:", "Camera", result9);
end;

local success10, result10 = pcall(function() -- Line: 83
    -- upvalues: StageAnimator (copy), AudioEngine (copy), Gameplay (copy)
    StageAnimator.ClapLevel = AudioEngine.Clapping;
    StageAnimator.Start(Gameplay);
end);

if not success10 then
    warn("[JBS] client start step failed:", "StageAnimator", result10);
end;

local success11, result11 = pcall(function() -- Line: 88
    -- upvalues: script_Parent (copy), Gameplay (copy), StageAnimator (copy)
    require(script_Parent.Gameplay.SoloLights).Start(Gameplay, StageAnimator);
end);

if not success11 then
    warn("[JBS] client start step failed:", "SoloLights", result11);
end;

local u9 = nil;
local success12, result12 = pcall(function() -- Line: 93
    -- upvalues: u9 (ref), script_Parent (copy)
    u9 = require(script_Parent.Gameplay.PracticePose);
    u9.Start();
end);

if not success12 then
    warn("[JBS] client start step failed:", "PracticePose", result12);
end;

local u10 = nil;
local success13, result13 = pcall(function() -- Line: 99
    -- upvalues: u10 (ref), script_Parent (copy)
    u10 = require(script_Parent.Gameplay.PracticeDoors);
    u10.Start();
end);

if not success13 then
    warn("[JBS] client start step failed:", "PracticeDoors", result13);
end;

local success14, result14 = pcall(function() -- Line: 104
    -- upvalues: script_Parent (copy)
    require(script_Parent.Gameplay.XmasDecor).Start();
end);

if not success14 then
    warn("[JBS] client start step failed:", "XmasDecor", result14);
end;

local success15, result15 = pcall(function() -- Line: 109
    -- upvalues: script_Parent (copy)
    require(script_Parent.Gameplay.LowDetail).Start();
end);

if not success15 then
    warn("[JBS] client start step failed:", "LowDetail", result15);
end;

local success16, result16 = pcall(function() -- Line: 115
    -- upvalues: script_Parent (copy), Gameplay (copy)
    require(script_Parent.Audio.Applause).Start(Gameplay);
end);

if not success16 then
    warn("[JBS] client start step failed:", "Applause", result16);
end;

local success17, result17 = pcall(function() -- Line: 124
    -- upvalues: State (copy)
    local function apply() -- Line: 125
        -- upvalues: State (ref)
        local v11 = State.HasPass("VIP");
        local JazzClub = workspace:FindFirstChild("JazzClub");

        if not JazzClub then
            return;
        end;

        for _, descendant in JazzClub:GetDescendants() do
            if descendant:IsA("BasePart") and descendant:GetAttribute("VIP") == true then
                descendant.CanCollide = not v11;
                descendant.LocalTransparencyModifier = v11 and 0.6 or 0;
            end;
        end;
    end;

    State.PassesChanged:Connect(apply);
    task.delay(2, apply);
    apply();
end);

if not success17 then
    warn("[JBS] client start step failed:", "VIPGate", result17);
end;

local success18, result18 = pcall(function() -- Line: 147
    -- upvalues: AudioEngine (copy), Gameplay (copy), State (copy), Actions (copy)
    local u12 = {};

    local function settled() -- Line: 149
        -- upvalues: AudioEngine (ref)
        return AudioEngine.SongIn();
    end;

    local function check(p13) -- Line: 152
        -- upvalues: Gameplay (ref), State (ref), u12 (copy), AudioEngine (ref), Actions (ref)
        if Gameplay.ReadyEnabled == false or (type(p13) ~= "table" or (p13.Phase ~= "Reveal" or State.MyChair())) then
            return;
        end;

        local Ballot = p13.Ballot;

        if type(Ballot) ~= "table" or (type(Ballot.Id) ~= "number" or (Ballot.Winner == nil or u12[Ballot.Id])) then
            return;
        end;

        local v14;

        if type(Ballot.Options) == "table" then
            v14 = Ballot.Options[Ballot.Winner];
        else
            v14 = false;
        end;

        local u15;

        if type(v14) == "table" then
            u15 = v14.SongId;
        else
            u15 = false;
        end;

        if type(u15) ~= "string" then
            return;
        end;

        u12[Ballot.Id] = true;
        task.spawn(function() -- Line: 166
            -- upvalues: AudioEngine (ref), State (ref), Actions (ref), Ballot (copy), u15 (copy)
            local os_clock_ret = os.clock();

            while not AudioEngine.SongIn() and os.clock() - os_clock_ret < 4 do
                task.wait(0.1);
            end;

            if not State.MyChair() then
                Actions.Call("Ready", {
                    ballot = Ballot.Id,
                    song = u15
                });
            end;
        end);
    end;

    State.Changed:Connect(check);
    check(State.Current);
end);

if not success18 then
    warn("[JBS] client start step failed:", "AudienceReady", result18);
end;

local success19, result19 = pcall(function() -- Line: 182
    -- upvalues: Net (copy), AudioEngine (copy), StageAnimator (copy)
    Net.Event("Spotlight").OnClientEvent:Connect(function(p16) -- Line: 183
        -- upvalues: AudioEngine (ref), StageAnimator (ref)
        if type(p16) ~= "table" or p16.Kind ~= "Ovation" then
            return;
        end;

        task.delay(0.4, function() -- Line: 188
            -- upvalues: AudioEngine (ref)
            AudioEngine.PlayCrowd("Whistle", 0.6, 1);
        end);
        task.delay(1.3, function() -- Line: 191
            -- upvalues: AudioEngine (ref)
            AudioEngine.PlayCrowd("Whistle", 0.5, 1.08);
        end);
        StageAnimator.Ovation(nil, 6);
    end);
end);

if not success19 then
    warn("[JBS] client start step failed:", "Ovation", result19);
end;

local function method(u17, u18) -- Line: 200
    return function(p19, ...) -- Line: 201
        -- upvalues: u17 (copy), u18 (copy)
        if p19 == u17 then
            return u18(...);
        end;

        return u18(p19, ...);
    end;
end;

local u20 = {};

local function u23(p21, p22) -- Line: 210
    -- upvalues: AudioEngine (copy)
    AudioEngine.PlayUI(p21, p22);
end;

function u20.PlayUI(p24, ...) -- Line: 201
    -- upvalues: u20 (copy), u23 (copy)
    if p24 == u20 then
        return u23(...);
    end;

    return u23(p24, ...);
end;

local function u28(p25, p26, p27) -- Line: 215
    -- upvalues: Clock (copy), AudioEngine (copy)
    if Clock.HasMixer() then
        return AudioEngine.PlayUIAt(p25, Clock.MixerSeen(p26), p27);
    end;

    return nil;
end;

function u20.PlayUIAt(p29, ...) -- Line: 201
    -- upvalues: u20 (copy), u28 (copy)
    if p29 == u20 then
        return u28(...);
    end;

    return u28(p29, ...);
end;

local function u30() -- Line: 222
    -- upvalues: AudioEngine (copy), Clock (copy)
    return math.max(0.35, AudioEngine.BandLead()) + math.max(0, -Clock.VisualOffset);
end;

function u20.UILead(p31, ...) -- Line: 201
    -- upvalues: u20 (copy), u30 (copy)
    if p31 == u20 then
        return u30(...);
    end;

    return u30(p31, ...);
end;

local function u33(p32) -- Line: 225
    -- upvalues: AudioEngine (copy)
    AudioEngine.Cancel(p32);
end;

function u20.CancelUI(p34, ...) -- Line: 201
    -- upvalues: u20 (copy), u33 (copy)
    if p34 == u20 then
        return u33(...);
    end;

    return u33(p34, ...);
end;

local function u38(p35, p36, p37) -- Line: 228
    -- upvalues: AudioEngine (copy)
    AudioEngine.PlayCrowd(p35, p36, p37);
end;

function u20.PlayCrowd(p39, ...) -- Line: 201
    -- upvalues: u20 (copy), u38 (copy)
    if p39 == u20 then
        return u38(...);
    end;

    return u38(p39, ...);
end;

local function u42(p40, p41) -- Line: 231
    -- upvalues: AudioEngine (copy)
    AudioEngine.SetVolume(p40, p41);
end;

function u20.SetVolume(p43, ...) -- Line: 201
    -- upvalues: u20 (copy), u42 (copy)
    if p43 == u20 then
        return u42(...);
    end;

    return u42(p43, ...);
end;

local function u45(p44) -- Line: 235
    -- upvalues: script_Parent (copy), AudioEngine (copy)
    if p44 then
        return require(script_Parent.Audio.FirstSong).In(p44);
    end;

    return AudioEngine.Ready;
end;

function u20.IsReady(p46, ...) -- Line: 201
    -- upvalues: u20 (copy), u45 (copy)
    if p46 == u20 then
        return u45(...);
    end;

    return u45(p46, ...);
end;

local function u47() -- Line: 242
    -- upvalues: AudioEngine (copy)
    return AudioEngine.Status;
end;

function u20.Status(p48, ...) -- Line: 201
    -- upvalues: u20 (copy), u47 (copy)
    if p48 == u20 then
        return u47(...);
    end;

    return u47(p48, ...);
end;

local u49 = {
    DeviceChanged = Input.DeviceChanged
};

local function u50() -- Line: 247
    -- upvalues: Input (copy)
    return Input.DeviceKind();
end;

function u49.DeviceKind(p51, ...) -- Line: 201
    -- upvalues: u49 (copy), u50 (copy)
    if p51 == u49 then
        return u50(...);
    end;

    return u50(p51, ...);
end;

local function u54(p52, p53) -- Line: 250
    -- upvalues: Input (copy)
    return Input.KeyLabel(p52, p53);
end;

function u49.KeyLabel(p55, ...) -- Line: 201
    -- upvalues: u49 (copy), u54 (copy)
    if p55 == u49 then
        return u54(...);
    end;

    return u54(p55, ...);
end;

local function u57(p56) -- Line: 254
    -- upvalues: Input (copy)
    return Input.PadLabel(p56);
end;

function u49.PadLabel(p58, ...) -- Line: 201
    -- upvalues: u49 (copy), u57 (copy)
    if p58 == u49 then
        return u57(...);
    end;

    return u57(p58, ...);
end;

local function u61(p59, p60) -- Line: 258
    -- upvalues: Input (copy)
    if Input.SetContext then
        return Input.SetContext(p59, p60);
    end;

    return false;
end;

function u49.SetContext(p62, ...) -- Line: 201
    -- upvalues: u49 (copy), u61 (copy)
    if p62 == u49 then
        return u61(...);
    end;

    return u61(p62, ...);
end;

local function u65(p63) -- Line: 265
    -- upvalues: Input (copy)
    local v64;

    if Input.IsLaneKey == nil then
        v64 = false;
    else
        v64 = Input.IsLaneKey(p63) == true;
    end;

    return v64;
end;

function u49.IsLaneKey(p66, ...) -- Line: 201
    -- upvalues: u49 (copy), u65 (copy)
    if p66 == u49 then
        return u65(...);
    end;

    return u65(p66, ...);
end;

local u67 = {
    Modes = Camera.Modes,
    Changed = Camera.Changed,
    WatchChanged = Camera.WatchChanged
};

local function u70(p68) -- Line: 270
    -- upvalues: State (copy), Camera (copy), Settings (copy)
    if State.MyChair() == nil then
        if not table.find(Camera.Modes, p68) then
            return false;
        end;

        if Settings.Get().Camera ~= p68 then
            Settings.Set({
                Camera = p68
            });
        end;

        return Camera.SetWatching(p68 ~= "Free");
    end;

    local v69 = Camera.SetMode(p68);

    if v69 and Settings.Get().Camera ~= p68 then
        Settings.Set({
            Camera = p68
        });
    end;

    return v69;
end;

function u67.SetMode(p71, ...) -- Line: 201
    -- upvalues: u67 (copy), u70 (copy)
    if p71 == u67 then
        return u70(...);
    end;

    return u70(p71, ...);
end;

local function u72() -- Line: 287
    -- upvalues: Camera (copy)
    return Camera.Mode;
end;

function u67.GetMode(p73, ...) -- Line: 201
    -- upvalues: u67 (copy), u72 (copy)
    if p73 == u67 then
        return u72(...);
    end;

    return u72(p73, ...);
end;

local function u75(p74) -- Line: 290
    -- upvalues: Camera (copy)
    return Camera.SetWatching(p74);
end;

function u67.SetWatching(p76, ...) -- Line: 201
    -- upvalues: u67 (copy), u75 (copy)
    if p76 == u67 then
        return u75(...);
    end;

    return u75(p76, ...);
end;

local function u77() -- Line: 293
    -- upvalues: Camera (copy)
    return Camera.Watching;
end;

function u67.IsWatching(p78, ...) -- Line: 201
    -- upvalues: u67 (copy), u77 (copy)
    if p78 == u67 then
        return u77(...);
    end;

    return u77(p78, ...);
end;

local function u80(p79) -- Line: 296
    -- upvalues: Camera (copy)
    return Camera.SoloView(p79);
end;

function u67.SoloView(p81, ...) -- Line: 201
    -- upvalues: u67 (copy), u80 (copy)
    if p81 == u67 then
        return u80(...);
    end;

    return u80(p81, ...);
end;

local u82 = {
    State = State,
    Actions = Actions,
    Settings = Settings,
    Clock = Clock,
    Theme = UITheme,
    Signal = Signal,
    Net = Net,
    Audio = u20,
    Gameplay = Gameplay,
    Input = u49,
    Camera = u67
};
local u83 = script_Parent:FindFirstChild("UI") and script_Parent.UI:FindFirstChild("Init");
local u84 = nil;

if u83 then
    local success20, result20 = pcall(function() -- Line: 317
        -- upvalues: u83 (copy), u82 (copy), u84 (ref)
        local v85 = require(u83);
        v85.Start(u82);
        u84 = v85;
    end);

    if not success20 then
        warn("[JBS] client start step failed:", "UI", result20);
    end;
else
    warn("[JBS] UI/Init not found; running without menus");
end;

task.spawn(step, "BandTracks", function() -- Line: 328
    -- upvalues: RunService (copy), Config (copy), script_Parent (copy), State (copy)
    local v86 = RunService:IsStudio();

    for _, v in Config.Audio.BandTracks.Places do
        if not v86 then
            if v.Id == game.PlaceId then
                v86 = v.On == true;
            else
                v86 = false;
            end;
        end;
    end;

    if v86 then
        require(script_Parent.Audio:WaitForChild("BandTracks", 10)).Boot(State);
    end;
end);
local success20, result20 = pcall(function() -- Line: 340
    -- upvalues: script_Parent (copy), u84 (ref), u82 (copy)
    require(script_Parent.Core.FunnelReport).Start(u84, u82);
end);

if not success20 then
    warn("[JBS] client start step failed:", "FunnelReport", result20);
end;

if RunService:IsStudio() then
    local function devAutoplayKit() -- Line: 349
        -- upvalues: Players (copy), Gameplay (copy)
        local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui");
        local v87 = os.clock() + 10;

        while not Gameplay.AutoplayKit and os.clock() < v87 do
            for _, v in { "JBS_DevAutoplay", "JBS_Owner" } do
                local v88;

                if PlayerGui then
                    v88 = PlayerGui:FindFirstChild(v);
                else
                    v88 = PlayerGui;
                end;

                if v88 then
                    v88 = v88:FindFirstChild("Autoplay");
                end;

                if v88 and not Gameplay.AutoplayKit then
                    local success21, result21 = pcall(require, v88);

                    if not success21 then
                        warn("[JBS] autoplay driver:", result21);
                    end;
                end;
            end;

            if not Gameplay.AutoplayKit then
                task.wait(0.25);
            end;
        end;

        return Gameplay.AutoplayKit ~= nil;
    end;

    local BindableFunction = Instance.new("BindableFunction");
    BindableFunction.Name = "JBS_DevClient";

    function BindableFunction.OnInvoke(p89, p90) -- Line: 371
        -- upvalues: Gameplay (copy), SoloFollow (copy), devAutoplayKit (copy), u9 (ref), u10 (ref), script_Parent (copy), Camera (copy), AudioEngine (copy), Actions (copy), Settings (copy), State (copy), u84 (ref), Players (copy), StageAnimator (copy), Input (copy)
        if p89 == "status" then
            return Gameplay.DevStatus();
        end;

        if p89 == "solofollow" then
            return SoloFollow.DevState(Gameplay);
        end;

        if p89 == "castfollow" then
            return SoloFollow.DevCast(Gameplay);
        end;

        if p89 == "autoplay" then
            if p90 == false then
                return Gameplay.SetAutoplay(false);
            end;

            if not devAutoplayKit() then
                return false, "no autoplay driver (Services/Admin delivers OwnerClient/Autoplay in Studio)";
            end;

            Gameplay.Autoplay = true;

            return true;
        end;

        if p89 == "missEvery" then
            Gameplay.AutoplayMissEvery = tonumber(p90) or 0;

            return true;
        end;

        if p89 == "autoplayHands" then
            if p90 == false or devAutoplayKit() then
                return Gameplay.SetAutoplay(p90 ~= false);
            end;

            return false, "no autoplay driver (Services/Admin delivers OwnerClient/Autoplay in Studio)";
        end;

        if p89 == "practice" then
            return Gameplay.StartPractice(p90);
        end;

        if p89 == "stopPractice" then
            return Gameplay.StopPractice();
        end;

        if p89 == "practicepose" then
            if u9 then
                return u9.DevState();
            end;

            return false;
        end;

        if p89 == "practicedoors" then
            if u10 then
                return u10.DevState();
            end;

            return false;
        end;

        if p89 == "sololights" then
            return require(script_Parent.Gameplay.SoloLights).DevState(p90);
        end;

        if p89 == "preview" then
            return Gameplay.PreviewSong(p90);
        end;

        if p89 == "camera" then
            return Camera.SetMode(p90);
        end;

        if p89 == "voices" then
            return AudioEngine.DevVoices();
        end;

        if p89 == "phonemix" then
            return AudioEngine.DevPhoneMix(p90);
        end;

        if p89 == "action" then
            local table_clone_ret = table.clone(p90 or {});
            local action = table_clone_ret.action;
            table_clone_ret.action = nil;

            return Actions.Call(action, table_clone_ret);
        end;

        if p89 == "setSettings" then
            Settings.Set(p90);

            return Settings.Get();
        end;

        if p89 == "replays" then
            return State.Profile and State.Profile.Replays;
        end;

        if p89 == "playReplay" then
            local v91 = State.Profile and State.Profile.Replays or {};

            if not p90 then
                p90 = v91[#v91] and v91[#v91].Id;
            end;

            if not p90 then
                return false, "no replays";
            end;

            local v92 = Actions.Call("GetReplay", {
                id = p90
            });

            if v92.ok then
                return Gameplay.PlayReplay(v92.data);
            end;

            return false, v92.err;
        end;

        if p89 == "replayProgress" then
            return Gameplay.ReplayProgress();
        end;

        if p89 == "stopReplay" then
            return Gameplay.StopReplay();
        end;

        if p89 == "open" then
            if not u84 then
                return false;
            end;

            local string_match_ret, v93 = string.match(tostring(p90), "^([^:]+):?(.*)$");
            u84.Open(string_match_ret, v93 ~= "" and {
                Tab = v93
            } or nil);
            local v94;

            if u84.Windows[string_match_ret] == nil then
                v94 = false;
            else
                v94 = u84.Windows[string_match_ret].IsOpen();
            end;

            return v94;
        end;

        if p89 == "closeAll" then
            if u84 then
                u84.CloseAll();
            end;

            return true;
        end;

        if p89 == "windows" then
            local v95 = {};

            for i, v in u84 and u84.Windows or {} do
                v95[i] = v.IsOpen();
            end;

            return v95;
        end;

        if p89 == "settings" then
            return Settings.Get();
        end;

        if p89 == "notify" then
            State.Notified:Fire(p90);

            return true;
        end;

        if p89 == "banner" then
            local v96 = u84 and u84.Screens and u84.Screens.Voting;

            if not (v96 and v96.Banner) then
                return false;
            end;

            v96.Banner(p90);

            return true;
        end;

        if p89 == "audience" then
            local v97 = u84 and u84.Screens and u84.Screens.Audience;
            local v98 = v97 and v97.DevState and v97.DevState();

            return v98;
        end;

        if p89 == "throw" then
            local v99 = u84 and u84.Screens and u84.Screens.Audience;
            local v100 = v99 and v99.Throw and v99.Throw(p90 or "Flower");
            local v101 = v99 and v99.DevState and v99.DevState();

            return v100, v101;
        end;

        if p89 == "throwfx" then
            local v102 = u84 and u84.Screens and u84.Screens.Audience;
            local v103 = type(p90) == "table" and p90 and p90 or {};
            local v104;

            if v103.own == true then
                v104 = nil;
            else
                v104 = Players.LocalPlayer;
            end;

            local v105 = v102 and v102.PlayThrow and v102.PlayThrow(v103.kind or "Flower", v103.chair or "ALTO_LEAD", v104, v103.reduced == true, nil, v103.skin);

            return v105;
        end;

        if p89 == "soloresult" then
            local v106 = u84 and u84.Screens and u84.Screens.Audience;

            if v106 then
                local ShowSoloResult = v106.ShowSoloResult;
                v106 = ShowSoloResult and (v106.ShowSoloResult(p90) or true) or ShowSoloResult;
            end;

            return v106;
        end;

        if p89 == "solowords" then
            local v107 = u84 and u84.Screens and u84.Screens.Audience;
            local v108 = v107 and v107.RehearseWords and v107.RehearseWords(p90);

            return v108;
        end;

        if p89 == "encoreshow" then
            local v109 = u84 and u84.Screens and u84.Screens.EncoreShow;
            local v110 = v109 and v109.Rehearse and v109.Rehearse(p90);

            return v110;
        end;

        if p89 == "songsloading" then
            local v111 = u84 and u84.Screens and u84.Screens.SongsLoading;
            local v112 = v111 and v111.Rehearse and v111.Rehearse(p90);

            return v112;
        end;

        if p89 == "sfx" then
            if type(p90) == "table" then
                AudioEngine.PlayApplause(p90.clap, AudioEngine.MixerNow() + (p90.delay or 0), p90.salt);
                p90 = nil;
            end;

            local v113 = AudioEngine.DevSfx(p90);
            v113.Claps = StageAnimator.DevClaps();

            return v113;
        end;

        if p89 == "applause" then
            local Applause = require(script_Parent.Audio.Applause);

            if type(p90) == "string" then
                return Applause.MeasureHead(p90);
            end;

            return Applause.DevState();
        end;

        if p89 == "screen" then
            local v114 = u84 and u84.Screens and u84.Screens[tostring(p90)];
            local v115 = v114 and v114.DevState and v114.DevState();

            return v115;
        end;

        if p89 == "exprtip" then
            local RhythmHUD = require(script_Parent.Gameplay.RhythmHUD);

            if p90 == nil then
                return RhythmHUD.TipState();
            end;

            return RhythmHUD.DevTip(p90);
        end;

        if p89 == "swipe" then
            return require(script_Parent.Gameplay.RhythmHUD).DevSwipe(p90);
        end;

        if p89 == "timing" then
            local v116 = type(p90) == "table" and p90 and p90 or {};

            if v116.Cmd == "hits" then
                if type(v116.Arg) == "boolean" then
                    require(script_Parent.Gameplay.HitTiming).CountAutoplay = v116.Arg;
                end;

                return Gameplay.HitTimingFor(Input.DeviceKind()) or false;
            end;

            if v116.Cmd == "open" then
                return Gameplay.StartCalibration(function(p117) -- Line: 566
                    _G.JBS_TimingResult = p117 or false;
                end);
            end;

            return require(script_Parent.Gameplay.TimingTest).Dev(v116.Cmd or "state", v116.Arg);
        end;

        if p89 == "hints" then
            local v118 = u84 and u84.Hints;
            local v119 = v118 and v118.DevState and v118.DevState(p90);

            return v119;
        end;

        if p89 ~= "ovation" then
            return "unknown command";
        end;

        AudioEngine.PlayApplause("End");
        Camera.Focus(p90 or "ALTO_LEAD", 4.5);
        StageAnimator.Ovation(p90, 6);

        return true;
    end;

    BindableFunction.Parent = Players.LocalPlayer;
end;

Players.LocalPlayer:SetAttribute("JBS_ClientReady", true);