-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Signal = require(Shared.Signal);
local Config = require(Shared.Config);
local Chairs = require(Shared.Chairs);
local Timing = require(Shared.Timing);
local LaneLooks = require(Shared:WaitForChild("LaneLooks"));
local u1 = {
    Changed = Signal.new(),
    DeviceKeys = { "KeyboardMouse", "Gamepad", "Touch" },
    OffsetTables = { "AudioOffsets", "InputOffsets", "VisualOffsets" },
    Ranges = {
        LaneWidth = { 0.75, 1.5, 1 },
        TouchSpacing = { 0.8, 1.4, 1 },
        TriggerThreshold = { 0.1, 0.9, 0.5 },
        TouchPadSize = { 0.8, 1.5, 1 },
        TouchSplitRaise = { 0, 0.4, 0 },
        TouchSplitInset = { 0, 0.2, 0 },
        LaneOpacity2 = { 0.1, 1, 0.5 },
        NoteSize = { 0.1, 2.5, 1 },
        NoteSpeed = { 0.5, 7.5, Config.DefaultNoteSpeed }
    },
    Defaults = {
        NoteSpeed = Config.DefaultNoteSpeed
    }
};
local v2 = { "Soloist" };
local u3 = {
    Keyboard = "KeyboardMouse",
    KeyboardMouse = "KeyboardMouse",
    Mouse = "KeyboardMouse",
    Gamepad = "Gamepad",
    Touch = "Touch"
};

for _, v in Chairs.List do
    table.insert(v2, v.Id);
end;

u1.Options = {
    ImprovTouchLayout = { "Auto", "Row", "Split" },
    RhythmTouchLayout = { "Auto", "Row", "Split" },
    ColorBlind = { "Off", "Deuteranopia", "Protanopia", "Tritanopia" },
    AudienceEffects = { "Full", "Reduced", "Off" },
    PadLayout = { "Shoulders", "Face", "DPad" },
    PadImprov = { "Spec", "Shoulders" },
    BandCamera = { "Musician", "Instrument", "Stage", "Front", "Audience", "Orbit", "Section", "Cinematic", "Free" },
    Camera = { "Stage", "Front", "Audience", "Orbit", "Section", "Cinematic", "Follow", "Free" },
    FollowChair = v2,
    LowDetail = { "Auto", "On", "Off" },
    ButtonStyle = LaneLooks.Styles
};
local u4 = {
    ReducedFlashing = false,
    ReducedParticles = false,
    CameraCuts = true,
    BeatGuide = true,
    HarmonyGuide = true,
    CompactHUD = false,
    HitSounds = true,
    Hints = true,
    PadChords = true,
    SoloDepthOfField = true,
    Mistakes = true,
    ReverseNotes = false,
    HeadBob = true
};
local u5 = {
    Volumes = table.clone(Config.Audio.DefaultVolumes),
    AudioOffset = 0,
    AudioOffsets = {
        KeyboardMouse = 0,
        Gamepad = 0,
        Touch = 0
    },
    VisualOffset = 0,
    Difficulty = Config.DefaultDifficulty,
    NoteSpeed = Config.DefaultNoteSpeed,
    ReducedMotion = false,
    HighContrast = false,
    LaneLabels = true,
    ImprovLabels = "Degrees",
    PreferImprov = true,
    WantSolos = true,
    Keys = {
        Lanes = { "D", "F", "J", "K" },
        Improv = { "A", "S", "D", "F", "J", "K", "L", "Semicolon" },
        Octave = table.clone(Config.Improv.OctaveKeys)
    },
    Camera = "Stage",
    BandCamera = "Musician",
    Welcomed = false,
    Hints = true,
    LaneWidth = 1,
    TouchSpacing = 1,
    ImprovTouchLayout = "Auto",
    ColorBlind = "Off",
    ReducedFlashing = false,
    ReducedParticles = false,
    CameraCuts = true,
    BeatGuide = true,
    HarmonyGuide = true,
    CompactHUD = false,
    HitSounds = true,
    AudienceEffects = "Full",
    PadLayout = "Shoulders",
    PadImprov = "Spec",
    TriggerThreshold = 0.5,
    PadKeys = {
        Lanes = {},
        Improv = {},
        Octave = {}
    },
    RhythmTouchLayout = "Auto",
    TouchPadSize = 1,
    TouchSplitRaise = 0,
    TouchSplitInset = 0,
    PadChords = true,
    FollowChair = "Soloist",
    SoloDepthOfField = true,
    Mistakes = true,
    LaneOpacity2 = 0.5,
    ReverseNotes = false,
    NoteSize = 1,
    HeadBob = true,
    LowDetail = "Auto",
    ButtonStyle = LaneLooks.Styles[1],
    InputOffsets = {
        KeyboardMouse = 0,
        Gamepad = 0,
        Touch = 0
    },
    VisualOffsets = {
        KeyboardMouse = 0,
        Gamepad = 0,
        Touch = 0
    }
};
local u6 = {
    BandCamera = "Musician",
    CameraCuts = true,
    SoloDepthOfField = true
};
local u7 = false;
local u8 = false;
local u9 = nil;
local u10 = nil;

local function deviceNow() -- Line: 190
    -- upvalues: u10 (ref)
    if u10 == nil then
        local success, result = pcall(function() -- Line: 192
            return require(script.Parent.Parent.Gameplay.Input);
        end);

        if not success or type(result) ~= "table" then
            result = false;
        end;

        u10 = result;
    end;

    return not (u10 and u10.DeviceKind) and "Keyboard" or u10.DeviceKind();
end;

function u1.Get() -- Line: 200
    -- upvalues: u5 (copy)
    return u5;
end;

function u1.IsLoaded() -- Line: 204
    -- upvalues: u7 (ref)
    return u7;
end;

local function merge(p11, p12) -- Line: 208
    local v13 = {};

    for i, v in p12 do
        if type(v) == "table" and type(p11[i]) == "table" then
            local v14 = i;

            for i2, v3 in v do
                if p11[v14][i2] ~= v3 then
                    local v15 = p11[v14];
                    local v16;

                    if type(v3) == "table" then
                        v16 = table.clone(v3);
                    else
                        v16 = v3;
                    end;

                    v15[i2] = v16;
                    v13[v14] = true;
                end;
            end;
        elseif p11[i] ~= v then
            local v17;

            if type(v) == "table" then
                v17 = table.clone(v);
            else
                v17 = v;
            end;

            p11[i] = v17;
            v13[i] = true;
        end;
    end;

    return v13;
end;

local function clampOffset(p18) -- Line: 226
    local v19 = tonumber(p18);

    if not v19 or v19 ~= v19 then
        return 0;
    end;

    local math_floor_ret = math.floor(v19 + 0.5);

    return math.clamp(math_floor_ret, -300, 300);
end;

function u1.LaneOpacityFromOld(p20) -- Line: 239
    -- upvalues: u1 (copy)
    if type(p20) ~= "number" or (p20 ~= p20 or (p20 < 0 or p20 >= 1)) then
        return nil;
    end;

    local LaneOpacity2 = u1.Ranges.LaneOpacity2;
    local v21 = math.floor(p20 * 0.8200000000000001 * 100 + 0.5) / 100;

    return math.clamp(v21, LaneOpacity2[1], LaneOpacity2[2]);
end;

local function sanitize(p22) -- Line: 248
    -- upvalues: u1 (copy), u5 (copy), u4 (copy), Timing (copy), Config (copy)
    for i, v in u1.Ranges do
        local v23 = tonumber(u5[i]);
        local v24;

        if v23 and v23 == v23 then
            v24 = math.clamp(v23, v[1], v[2]);
        else
            v24 = v[3];
        end;

        if v24 ~= u5[i] then
            u5[i] = v24;
            p22[i] = true;
        end;
    end;

    for i, v in u1.Options do
        if not table.find(v, u5[i]) then
            u5[i] = v[1];
            p22[i] = true;
        end;
    end;

    for i, v in u4 do
        if type(u5[i]) ~= "boolean" then
            u5[i] = v;
            p22[i] = true;
        end;
    end;

    if not Timing.IsDifficulty(u5.Difficulty) then
        u5.Difficulty = Timing.CurrentDifficultyId(u5.Difficulty) or Config.DefaultDifficulty;
        p22.Difficulty = true;
    end;

    if type(u5.PadKeys) ~= "table" then
        u5.PadKeys = {
            Lanes = {},
            Improv = {},
            Octave = {}
        };
        p22.PadKeys = true;
    end;

    for _, v in { "Lanes", "Improv", "Octave" } do
        if type(u5.PadKeys[v]) ~= "table" then
            u5.PadKeys[v] = {};
            p22.PadKeys = true;
        end;
    end;

    if type(u5.Keys) ~= "table" then
        u5.Keys = {
            Lanes = { "D", "F", "J", "K" },
            Improv = { "A", "S", "D", "F", "J", "K", "L", "Semicolon" }
        };
        p22.Keys = true;
    end;

    local Octave = u5.Keys.Octave;

    if type(Octave) ~= "table" or (type(Octave[1]) ~= "string" or (type(Octave[2]) ~= "string" or Octave[1] == Octave[2])) then
        u5.Keys.Octave = table.clone(Config.Improv.OctaveKeys);
        p22.Keys = true;
    end;

    if type(u5.AudioOffsets) ~= "table" then
        u5.AudioOffsets = {};
        p22.AudioOffsets = true;
    end;

    for _, v in u1.DeviceKeys do
        local v25 = u5.AudioOffsets[v];
        local v26;

        if type(v25) == "number" then
            local v27 = tonumber(v25);

            if v27 and v27 == v27 then
                local math_floor_ret = math.floor(v27 + 0.5);
                v26 = math.clamp(math_floor_ret, -300, 300);
            else
                v26 = 0;
            end;
        else
            local v28 = tonumber(u5.AudioOffset);

            if v28 and v28 == v28 then
                local math_floor_ret = math.floor(v28 + 0.5);
                v26 = math.clamp(math_floor_ret, -300, 300);
            else
                v26 = 0;
            end;
        end;

        if v26 ~= v25 then
            u5.AudioOffsets[v] = v26;
            p22.AudioOffsets = true;
        end;
    end;

    for _, v in { "InputOffsets", "VisualOffsets" } do
        if type(u5[v]) ~= "table" then
            u5[v] = {};
            p22[v] = true;
        end;

        local v29 = v;

        for _, v3 in u1.DeviceKeys do
            local v30 = u5[v29][v3];
            local v31 = v29 ~= "VisualOffsets" and 0 or u5.VisualOffset;
            local v32;

            if type(v30) == "number" then
                local v33 = tonumber(v30);

                if v33 and v33 == v33 then
                    local math_floor_ret = math.floor(v33 + 0.5);
                    v32 = math.clamp(math_floor_ret, -300, 300);
                else
                    v32 = 0;
                end;
            else
                local v34 = tonumber(v31);

                if v34 and v34 == v34 then
                    local math_floor_ret = math.floor(v34 + 0.5);
                    v32 = math.clamp(math_floor_ret, -300, 300);
                else
                    v32 = 0;
                end;
            end;

            if v32 ~= v30 then
                u5[v29][v3] = v32;
                p22[v29] = true;
            end;
        end;
    end;
end;

local u35 = 0;
local u36 = 0;
local u37 = nil;

local function send() -- Line: 328
    -- upvalues: u8 (ref), u9 (ref), u5 (copy), u36 (ref), u37 (ref)
    u8 = false;
    local v38 = u9.Call("SaveSettings", {
        settings = u5
    });

    if type(v38) ~= "table" or (v38.ok ~= false or u36 >= 3) then
        if not u8 then
            u36 = 0;
        end;

        return;
    end;

    u36 = u36 + 1;
    u37(2.5);
end;

u37 = function(p39) -- Line: 338, Name: queueSave
    -- upvalues: u9 (ref), u8 (ref), u35 (ref), send (copy)
    if not u9 or u8 then
        return;
    end;

    u8 = true;
    u35 = u35 + 1;
    local u40 = u35;
    task.delay(p39 or 1.5, function() -- Line: 345
        -- upvalues: u8 (ref), u35 (ref), u40 (copy), send (ref)
        if u8 and u35 == u40 then
            send();
        end;
    end);
end;

function u1.Flush() -- Line: 351
    -- upvalues: u9 (ref), u8 (ref), u35 (ref), send (copy)
    if u9 and u8 then
        u35 = u35 + 1;
        task.spawn(send);
    end;
end;

function u1.Set(p41, p42, p43) -- Line: 358
    -- upvalues: u1 (copy), u3 (copy), deviceNow (copy), merge (copy), u5 (copy), sanitize (copy), u37 (ref)
    if p41 == u1 then
        p41 = p42;
        p42 = p43;
    end;

    if type(p41) ~= "table" then
        return;
    end;

    if type(p41.VisualOffset) == "number" and p41.VisualOffsets == nil then
        p41 = table.clone(p41);
        local v44 = {};
        local v45 = u3[deviceNow()] or "KeyboardMouse";
        local v46 = tonumber(p41.VisualOffset);
        local v47;

        if v46 and v46 == v46 then
            local math_floor_ret = math.floor(v46 + 0.5);
            v47 = math.clamp(math_floor_ret, -300, 300);
        else
            v47 = 0;
        end;

        v44[v45] = v47;
        p41.VisualOffsets = v44;
    end;

    local v48 = merge(u5, p41);

    if next(v48) == nil then
        return;
    end;

    sanitize(v48);
    u1.Changed:Fire(u5, v48);

    if not p42 then
        u37();
    end;
end;

function u1.DeviceKey(p49, p50) -- Line: 382
    -- upvalues: u1 (copy), u3 (copy)
    if p49 == u1 then
        p49 = p50;
    end;

    return u3[p49];
end;

local function saved(p51, p52, p53) -- Line: 390
    -- upvalues: u5 (copy), u3 (copy)
    local v54;

    if type(u5[p51]) == "table" then
        v54 = u5[p51][u3[p52] or "KeyboardMouse"];
    else
        v54 = false;
    end;

    if type(v54) == "number" then
        p53 = v54;
    end;

    local v55 = tonumber(p53);

    if not v55 or v55 ~= v55 then
        return 0;
    end;

    local math_floor_ret = math.floor(v55 + 0.5);

    return math.clamp(math_floor_ret, -300, 300);
end;

function u1.JudgeOffsetFor(p56, p57) -- Line: 396
    -- upvalues: u1 (copy), u5 (copy), u3 (copy)
    if p56 == u1 then
        p56 = p57;
    end;

    local AudioOffset = u5.AudioOffset;
    local v58;

    if type(u5.AudioOffsets) == "table" then
        v58 = u5.AudioOffsets[u3[p56] or "KeyboardMouse"];
    else
        v58 = false;
    end;

    if type(v58) == "number" then
        AudioOffset = v58;
    end;

    local v59 = tonumber(AudioOffset);
    local v60;

    if v59 and v59 == v59 then
        local math_floor_ret = math.floor(v59 + 0.5);
        v60 = math.clamp(math_floor_ret, -300, 300);
    else
        v60 = 0;
    end;

    local v61;

    if type(u5.InputOffsets) == "table" then
        v61 = u5.InputOffsets[u3[p56] or "KeyboardMouse"];
    else
        v61 = false;
    end;

    local v62 = type(v61) ~= "number" and 0 or v61;
    local v63 = tonumber(v62);
    local v64;

    if v63 and v63 == v63 then
        local math_floor_ret = math.floor(v63 + 0.5);
        v64 = math.clamp(math_floor_ret, -300, 300);
    else
        v64 = 0;
    end;

    local v65 = tonumber(v60 + v64);

    if not v65 or v65 ~= v65 then
        return 0;
    end;

    local math_floor_ret = math.floor(v65 + 0.5);

    return math.clamp(math_floor_ret, -300, 300);
end;

function u1.VisualOffsetFor(p66, p67) -- Line: 404
    -- upvalues: u1 (copy), u5 (copy), u3 (copy)
    if p66 == u1 then
        p66 = p67;
    end;

    local VisualOffset = u5.VisualOffset;
    local v68;

    if type(u5.VisualOffsets) == "table" then
        v68 = u5.VisualOffsets[u3[p66] or "KeyboardMouse"];
    else
        v68 = false;
    end;

    if type(v68) == "number" then
        VisualOffset = v68;
    end;

    local v69 = tonumber(VisualOffset);

    if not v69 or v69 ~= v69 then
        return 0;
    end;

    local math_floor_ret = math.floor(v69 + 0.5);

    return math.clamp(math_floor_ret, -300, 300);
end;

function u1.SetTimingFor(p70, p71, p72) -- Line: 414
    -- upvalues: u3 (copy), u1 (copy)
    local v73 = u3[p70];

    if not v73 then
        return false;
    end;

    local v74 = {};

    if type(p71) == "number" and p71 == p71 then
        local v75 = {};
        local v76 = tonumber(p71);
        local v77;

        if v76 and v76 == v76 then
            local math_floor_ret = math.floor(v76 + 0.5);
            v77 = math.clamp(math_floor_ret, -300, 300);
        else
            v77 = 0;
        end;

        v75[v73] = v77;
        v74.InputOffsets = v75;
        v74.AudioOffsets = {
            [v73] = 0
        };
    end;

    if type(p72) == "number" and p72 == p72 then
        local v78 = {};
        local v79 = tonumber(p72);
        local v80;

        if v79 and v79 == v79 then
            local math_floor_ret = math.floor(v79 + 0.5);
            v80 = math.clamp(math_floor_ret, -300, 300);
        else
            v80 = 0;
        end;

        v78[v73] = v80;
        v74.VisualOffsets = v78;
    end;

    if next(v74) == nil then
        return false;
    end;

    u1.Set(v74);

    return true;
end;

function u1.ResetCalibration(p81, p82) -- Line: 434
    -- upvalues: u1 (copy)
    if p81 == u1 then
        p81 = p82;
    end;

    local v83 = {
        KeyboardMouse = 0,
        Gamepad = 0,
        Touch = 0
    };
    u1.Set({
        AudioOffset = 0,
        VisualOffset = 0,
        AudioOffsets = table.clone(v83),
        InputOffsets = table.clone(v83),
        VisualOffsets = table.clone(v83)
    }, p81);
end;

function u1.Start(p84, p85) -- Line: 442
    -- upvalues: u9 (ref), u7 (ref), merge (copy), u5 (copy), u1 (copy), u6 (copy), sanitize (copy)
    u9 = p85;

    local function fromProfile(p86) -- Line: 444
        -- upvalues: u7 (ref), merge (ref), u5 (ref), u1 (ref), u6 (ref), sanitize (ref)
        if p86 and (p86.Settings and not u7) then
            u7 = true;
            local Settings = p86.Settings;
            local v87 = merge(u5, Settings);

            if Settings.LaneOpacity2 == nil then
                local v88 = u1.LaneOpacityFromOld(Settings.LaneOpacity);

                if v88 ~= nil and v88 ~= u5.LaneOpacity2 then
                    u5.LaneOpacity2 = v88;
                    v87.LaneOpacity2 = true;
                end;
            end;

            u5.LaneOpacity = nil;
            v87.LaneOpacity = nil;
            local v89 = type(Settings.AudioOffsets) == "table" and (Settings.AudioOffsets or {}) or {};

            for _, v in u1.DeviceKeys do
                if type(v89[v]) ~= "number" then
                    local AudioOffsets = u5.AudioOffsets;
                    local v90 = tonumber(Settings.AudioOffset);
                    local v91;

                    if v90 and v90 == v90 then
                        local math_floor_ret = math.floor(v90 + 0.5);
                        v91 = math.clamp(math_floor_ret, -300, 300);
                    else
                        v91 = 0;
                    end;

                    AudioOffsets[v] = v91;
                    v87.AudioOffsets = true;
                end;
            end;

            local v92 = type(Settings.VisualOffsets) == "table" and (Settings.VisualOffsets or {}) or {};

            for _, v in u1.DeviceKeys do
                if type(v92[v]) ~= "number" then
                    local VisualOffsets = u5.VisualOffsets;
                    local v93 = tonumber(Settings.VisualOffset);
                    local v94;

                    if v93 and v93 == v93 then
                        local math_floor_ret = math.floor(v93 + 0.5);
                        v94 = math.clamp(math_floor_ret, -300, 300);
                    else
                        v94 = 0;
                    end;

                    VisualOffsets[v] = v94;
                    v87.VisualOffsets = true;
                end;
            end;

            for i, v in u6 do
                if u5[i] ~= v then
                    u5[i] = v;
                    v87[i] = true;
                end;
            end;

            if u5.Camera == "Free" then
                u5.Camera = "Stage";
                v87.Camera = true;
            end;

            sanitize(v87);
            u1.Changed:Fire(u5, v87);
        end;
    end;

    p84.ProfileChanged:Connect(fromProfile);
    fromProfile(p84.Profile);
end;

return u1;