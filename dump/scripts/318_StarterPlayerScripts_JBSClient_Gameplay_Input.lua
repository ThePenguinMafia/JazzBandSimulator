-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GuiService = game:GetService("GuiService");
local ProximityPromptService = game:GetService("ProximityPromptService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Signal = require(Shared.Signal);
local Config = require(Shared.Config);
local Octave = require(Shared.Octave);
local u1 = {
    Pressed = Signal.new(),
    Released = Signal.new(),
    DeviceChanged = Signal.new(),
    ContextChanged = Signal.new(),
    Mode = nil,
    HandsOff = false,
    ContextOrder = { "Calibration", "Improv", "Rhythm", "Menu", "Practice", "Camera", "Lobby" }
};
local u2 = {
    Lobby = true
};

local function handsOff() -- Line: 61
    -- upvalues: u1 (copy), u2 (copy)
    return u1.HandsOff and not u2.Calibration;
end;

local u3 = 0.016666666666666666;
local u4 = "Keyboard";
local u5 = {
    Lanes = { "D", "F", "J", "K" },
    Improv = { "A", "S", "D", "F", "J", "K", "L", "Semicolon" },
    Octave = table.clone(Config.Improv.OctaveKeys)
};
local u6 = {
    On = false,
    At = {},
    Code = {},
    Pad = {},
    Touch = {}
};
local u7 = { 1, -1 };
u1.PadLayouts = {
    Rhythm = {
        Shoulders = { "ButtonL1", "ButtonL2", "ButtonR2", "ButtonR1" },
        Face = { "ButtonX", "ButtonY", "ButtonB", "ButtonA" },
        DPad = { "DPadLeft", "DPadUp", "DPadRight", "DPadDown" }
    },
    Improv = {
        Spec = { "DPadLeft", "DPadUp", "DPadRight", "DPadDown", "ButtonX", "ButtonY", "ButtonB", "ButtonA" },
        Shoulders = { "ButtonL2", "ButtonL1", "ButtonR1", "ButtonR2", "ButtonX", "ButtonY", "ButtonB", "ButtonA" }
    }
};
u1.PadBindable = {
    ButtonA = true,
    ButtonB = true,
    ButtonX = true,
    ButtonY = true,
    ButtonL1 = true,
    ButtonL2 = true,
    ButtonR1 = true,
    ButtonR2 = true,
    ButtonL3 = true,
    ButtonR3 = true,
    DPadLeft = true,
    DPadRight = true,
    DPadUp = true,
    DPadDown = true
};
local u8 = {
    [Enum.KeyCode.ButtonL2] = true,
    [Enum.KeyCode.ButtonR2] = true
};
local u9 = {
    ButtonA = "A",
    ButtonB = "B",
    ButtonX = "X",
    ButtonY = "Y",
    ButtonL1 = "LB",
    ButtonL2 = "LT",
    ButtonR1 = "RB",
    ButtonR2 = "RT",
    ButtonL3 = "LS",
    ButtonR3 = "RS",
    DPadLeft = "←",
    DPadUp = "↑",
    DPadRight = "→",
    DPadDown = "↓"
};
local u10 = {
    ButtonA = "Cross",
    ButtonB = "Circle",
    ButtonX = "Square",
    ButtonY = "Triangle",
    ButtonL1 = "L1",
    ButtonL2 = "L2",
    ButtonR1 = "R1",
    ButtonR2 = "R2",
    ButtonL3 = "L3",
    ButtonR3 = "R3",
    DPadLeft = "←",
    DPadUp = "↑",
    DPadRight = "→",
    DPadDown = "↓"
};
local u11 = {
    Rhythm = "Shoulders",
    Improv = "Spec",
    Threshold = 0.5,
    PlayStation = nil,
    Custom = {
        Rhythm = nil,
        Improv = nil
    },
    Digital = {}
};
local u12 = {};
local u13 = {};
local u14 = {
    [Enum.KeyCode.ButtonL2] = 3,
    [Enum.KeyCode.ButtonR2] = 4
};
local u15 = {
    Poly = false,
    Enabled = true,
    Step = 2,
    Mods = {},
    Held = {},
    Refs = {}
};

local function pressTime() -- Line: 123
    -- upvalues: u3 (ref)
    return workspace:GetServerTimeNow() - u3 * 0.5;
end;

function u1.DeviceKind() -- Line: 127
    -- upvalues: u4 (ref)
    return u4;
end;

u1.PressTime = pressTime;

local function validPadList(p16, p17) -- Line: 135
    -- upvalues: u1 (copy)
    if type(p16) ~= "table" or #p16 ~= p17 then
        return nil;
    end;

    local v18 = {};

    for i = 1, p17 do
        local v19 = p16[i];

        if type(v19) ~= "string" or (not u1.PadBindable[v19] or v18[v19]) then
            return nil;
        end;

        v18[v19] = true;
        local _ = i;
    end;

    return table.clone(p16);
end;

function u1.ResolvePad(p20, p21) -- Line: 152
    -- upvalues: validPadList (copy), u1 (copy), Config (copy)
    local v22 = p20 or {};
    local v23 = type(v22.PadKeys) == "table" and (v22.PadKeys or {}) or {};

    if p21 == "Improv" then
        return validPadList(v23.Improv, 8) or table.clone(u1.PadLayouts.Improv[v22.PadImprov] or u1.PadLayouts.Improv.Spec);
    end;

    if p21 == "Octave" then
        return validPadList(v23.Octave, 2) or table.clone(Config.Improv.OctavePad[v22.PadImprov] or Config.Improv.OctavePad.Spec);
    end;

    return validPadList(v23.Lanes, 4) or table.clone(u1.PadLayouts.Rhythm[v22.PadLayout] or u1.PadLayouts.Rhythm.Shoulders);
end;

function u1.PadNames(p24) -- Line: 165
    -- upvalues: u11 (copy), u1 (copy), Config (copy)
    if p24 == "Improv" then
        return u11.Custom.Improv or u1.PadLayouts.Improv[u11.Improv];
    end;

    if p24 ~= "Octave" then
        return u11.Custom.Rhythm or u1.PadLayouts.Rhythm[u11.Rhythm];
    end;

    local v25 = u11.Custom.Octave or Config.Improv.OctavePad[u11.Improv] or {};
    local v26 = u1.PadNames("Improv");
    local v27 = {};
    local v28 = v25[1];

    if v28 and not table.find(v26, v28) then
        v27[1] = v28;
    end;

    local v29 = v25[2];

    if v29 and not table.find(v26, v29) then
        v27[2] = v29;
    end;

    return v27;
end;

local function isPlayStation() -- Line: 183
    -- upvalues: u11 (copy), UserInputService (copy)
    if u11.PlayStation == nil then
        local success, result = pcall(function() -- Line: 185
            -- upvalues: UserInputService (ref)
            return UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA);
        end);

        if success then
            success = result == "ButtonCross";
        end;

        u11.PlayStation = success;
    end;

    return u11.PlayStation;
end;

function u1.PadLabel(p30) -- Line: 194
    -- upvalues: u11 (copy), UserInputService (copy), u10 (copy), u9 (copy)
    if u11.PlayStation == nil then
        local success, result = pcall(function() -- Line: 185
            -- upvalues: UserInputService (ref)
            return UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA);
        end);

        if success then
            success = result == "ButtonCross";
        end;

        u11.PlayStation = success;
    end;

    local v31;

    if u11.PlayStation then
        v31 = u10;
    else
        v31 = u9;
    end;

    return v31[p30] or string.gsub(tostring(p30), "^Button", "");
end;

function u1.SetPad(p32) -- Line: 200
    -- upvalues: u11 (copy), u1 (copy), validPadList (copy), u15 (copy)
    local v33 = p32 or {};
    u11.Rhythm = not u1.PadLayouts.Rhythm[v33.PadLayout] and "Shoulders" or v33.PadLayout;
    u11.Improv = not u1.PadLayouts.Improv[v33.PadImprov] and "Spec" or v33.PadImprov;
    local v34 = type(v33.PadKeys) == "table" and (v33.PadKeys or {}) or {};
    u11.Custom.Rhythm = validPadList(v34.Lanes, 4);
    u11.Custom.Improv = validPadList(v34.Improv, 8);
    u11.Custom.Octave = validPadList(v34.Octave, 2);
    local v35 = tonumber(v33.TriggerThreshold);
    u11.Threshold = (not v35 or v35 ~= v35) and 0.5 or math.clamp(v35, 0.1, 0.9);
    u15.Enabled = v33.PadChords ~= false;

    if u1.Mode then
        u1.SetMode(u1.Mode);
    end;
end;

local u36 = {
    Semicolon = ";",
    Return = "Enter",
    KeypadEnter = "Num Enter",
    LeftShift = "Shift",
    RightShift = "R Shift"
};

local function keyboardLabel(u37) -- Line: 218
    -- upvalues: u36 (copy), UserInputService (copy)
    if u36[u37] then
        return u36[u37];
    end;

    local success, result = pcall(function() -- Line: 223
        -- upvalues: UserInputService (ref), u37 (copy)
        return UserInputService:GetStringForKeyCode(Enum.KeyCode[u37]);
    end);

    if success and (type(result) == "string" and (utf8.len(result) == 1 and string.match(result, "%S"))) then
        return string.upper(result);
    end;

    return u37;
end;

u1.KeyboardLabel = keyboardLabel;

function u1.KeyLabel(p38, p39) -- Line: 233
    -- upvalues: u4 (ref), u1 (copy), u5 (copy), keyboardLabel (copy)
    if u4 == "Gamepad" then
        local v40 = u1.PadNames(p38)[p39];

        return not v40 and "" or u1.PadLabel(v40);
    end;

    if u4 == "Touch" then
        return "";
    end;

    local v41;

    if p38 == "Improv" then
        v41 = u5.Improv;
    elseif p38 == "Octave" then
        v41 = u5.Octave;
    else
        v41 = u5.Lanes;
    end;

    local v42 = v41[p39];

    return not v42 and "" or keyboardLabel(v42);
end;

function u1.SetKeys(u43) -- Line: 247
    -- upvalues: u5 (copy), u1 (copy)
    if u43 and u43.Lanes then
        u5.Lanes = table.clone(u43.Lanes);
    end;

    if u43 and u43.Improv then
        u5.Improv = table.clone(u43.Improv);
    end;

    if u43 and (type(u43.Octave) == "table" and (type(u43.Octave[1]) == "string" and (type(u43.Octave[2]) == "string" and (u43.Octave[1] ~= u43.Octave[2] and pcall(function() -- Line: 256
        -- upvalues: u43 (copy)
        return Enum.KeyCode[u43.Octave[1]], Enum.KeyCode[u43.Octave[2]];
    end))))) then
        u5.Octave = { u43.Octave[1], u43.Octave[2] };
    end;

    if u1.Mode then
        u1.SetMode(u1.Mode);
    end;
end;

local u44 = {};
local u45 = {};

local function pressLane(p46, p47, p48) -- Line: 273
    -- upvalues: u12 (copy), u44 (copy), u45 (copy), u1 (copy), u3 (ref)
    local v49 = p46 .. p47;

    if u12[v49] then
        return;
    end;

    u12[v49] = true;
    u44[v49] = (u44[v49] or 0) + 1;
    local v50 = 0;

    for i in u12 do
        if string.sub(i, 1, #p46) == p46 then
            v50 = v50 + 1;
        end;
    end;

    u45[p46] = math.max(u45[p46] or 0, v50);
    u1.Pressed:Fire(p46, p47, p48 or workspace:GetServerTimeNow() - u3 * 0.5);
end;

function u1.PressCount(p51, p52, p53) -- Line: 291
    -- upvalues: u44 (copy), u45 (copy)
    if p53 then
        table.clear(u44);
        table.clear(u45);
    end;

    return p51 and p52 and (u44[p51 .. p52] or 0) or {
        Presses = table.clone(u44),
        Most = table.clone(u45)
    };
end;

local function releaseLane(p54, p55, p56) -- Line: 302
    -- upvalues: u12 (copy), u1 (copy), u3 (ref)
    local v57 = p54 .. p55;

    if not u12[v57] then
        return;
    end;

    u12[v57] = nil;
    u1.Released:Fire(p54, p55, p56 or workspace:GetServerTimeNow() - u3 * 0.5);
end;

function u1.Press(p58, p59, p60) -- Line: 312
    -- upvalues: u1 (copy), u2 (copy), pressLane (copy)
    if not (u1.HandsOff and not u2.Calibration) then
        pressLane(p58, p59, p60);
    end;
end;

function u1.Release(p61, p62, p63) -- Line: 318
    -- upvalues: u1 (copy), u2 (copy), u12 (copy), u3 (ref)
    if not (u1.HandsOff and not u2.Calibration) then
        local v64 = p61 .. p62;

        if not u12[v64] then
            return;
        end;

        u12[v64] = nil;
        u1.Released:Fire(p61, p62, p63 or workspace:GetServerTimeNow() - u3 * 0.5);
    end;
end;

u1.AutoPress = pressLane;
u1.AutoRelease = releaseLane;

function u1.IsDown(p65, p66) -- Line: 328
    -- upvalues: u12 (copy)
    return u12[p65 .. p66] == true;
end;

function u1.TriggerLevels(p67) -- Line: 335
    -- upvalues: u11 (copy)
    if p67 == "Improv" then
        return math.min(u11.Threshold, 0.15), 0.05;
    end;

    return u11.Threshold, math.max(0.05, u11.Threshold - 0.2);
end;

local function triggerLevel(p68, p69) -- Line: 342
    -- upvalues: u1 (copy)
    local v70, v71 = u1.TriggerLevels(p68.Mode);

    if v70 <= p69 then
        u1.Press(p68.Mode, p68.Lane);

        return;
    end;

    if p69 < v71 then
        u1.Release(p68.Mode, p68.Lane);
    end;
end;

local function readTrigger(u72, p73) -- Line: 351
    -- upvalues: UserInputService (copy)
    local success, result = pcall(function() -- Line: 352
        -- upvalues: UserInputService (ref), u72 (copy)
        return UserInputService:GetGamepadState(u72.Pad);
    end);

    if not success or type(result) ~= "table" then
        return nil;
    end;

    for _, v in result do
        if v.KeyCode == p73 then
            return v.Position.Z;
        end;
    end;

    return nil;
end;

local function pollTriggers() -- Line: 367
    -- upvalues: u13 (ref), u1 (copy), readTrigger (copy), u11 (copy)
    for i, v in u13 do
        if v.Mode == u1.Mode then
            v.Frames = v.Frames + 1;
            local v74 = readTrigger(v, i);

            if v74 and v74 > 0 then
                v.Analog = true;
                u11.Digital[v.Pad] = nil;
            end;

            if v.Analog then
                if v74 then
                    local v75, v76 = u1.TriggerLevels(v.Mode);

                    if v75 <= v74 then
                        u1.Press(v.Mode, v.Lane);
                    elseif v74 < v76 then
                        u1.Release(v.Mode, v.Lane);
                    end;
                end;
            elseif v.Frames >= 2 then
                u11.Digital[v.Pad] = true;
                u1.Press(v.Mode, v.Lane, v.T0);
            end;
        else
            u13[i] = nil;
        end;
    end;
end;

local u77 = {};
local u78 = nil;

function u1.HideTouchControls(p79, p80) -- Line: 401
    -- upvalues: u77 (copy), u78 (ref), GuiService (copy)
    if p80 then
        u77[p79] = true;
    else
        u77[p79] = nil;
    end;

    local u81 = next(u77) ~= nil;
    pcall(function() -- Line: 408
        -- upvalues: u81 (copy), u78 (ref), GuiService (ref)
        if not u81 or u78 ~= nil then
            if not u81 and u78 ~= nil then
                GuiService.TouchControlsEnabled = u78;
                u78 = nil;
            end;

            return;
        end;

        u78 = GuiService.TouchControlsEnabled;
        GuiService.TouchControlsEnabled = false;
    end);
end;

function u1.TouchControlsHidden() -- Line: 419
    -- upvalues: u78 (ref)
    return u78 ~= nil;
end;

function u1.SetImprovChords(p82, p83) -- Line: 427
    -- upvalues: u15 (copy), u1 (copy)
    local v84 = p82 == true;
    u15.Step = p83 == 1 and 1 or 2;

    if u15.Poly ~= v84 then
        u15.Poly = v84;

        if u1.Mode == "Improv" then
            u1.SetMode("Improv");
        end;
    end;
end;

function u1.ChordsActive() -- Line: 438
    -- upvalues: u15 (copy), u1 (copy)
    if not (u15.Poly and u15.Enabled) then
        return false;
    end;

    for _, v in u1.PadNames("Improv") do
        if v == "ButtonL2" or v == "ButtonR2" then
            return false;
        end;
    end;

    return true;
end;

function u1.ChordLanes(p85, p86) -- Line: 454
    -- upvalues: u15 (copy)
    local v87 = u15.Step or 2;
    local v88 = v87 == 1 and 4 or 7;
    local v89 = {};
    local v90 = {};

    for i = 0, (p86 or 1) - 1 do
        local v91 = p85 + v87 * i;
        local _ = i;

        while v91 > 8 do
            v91 = v91 - v88;
        end;

        if not v89[v91] then
            v89[v91] = true;
            table.insert(v90, v91);
        end;
    end;

    return v90;
end;

local function chordSize() -- Line: 471
    -- upvalues: u15 (copy), u14 (copy)
    local v92 = 1;

    for i in u15.Mods do
        v92 = math.max(v92, u14[i] or 1);
    end;

    return v92;
end;

local function chordPress(p93, p94) -- Line: 479
    -- upvalues: u1 (copy), u15 (copy), u14 (copy), u3 (ref)
    local ChordLanes = u1.ChordLanes;
    local v95 = 1;

    for i in u15.Mods do
        v95 = math.max(v95, u14[i] or 1);
    end;

    local v96 = ChordLanes(p94, v95);
    u15.Held[p93] = v96;
    local v97 = workspace:GetServerTimeNow() - u3 * 0.5;

    for _, v in v96 do
        u15.Refs[v] = (u15.Refs[v] or 0) + 1;

        if u15.Refs[v] == 1 then
            u1.Press("Improv", v, v97);
        end;
    end;
end;

local function chordRelease(p98) -- Line: 491
    -- upvalues: u15 (copy), u3 (ref), u1 (copy)
    local v99 = u15.Held[p98];

    if not v99 then
        return;
    end;

    u15.Held[p98] = nil;
    local v100 = workspace:GetServerTimeNow() - u3 * 0.5;

    for _, v in v99 do
        u15.Refs[v] = math.max(0, (u15.Refs[v] or 1) - 1);

        if u15.Refs[v] == 0 then
            u15.Refs[v] = nil;
            u1.Release("Improv", v, v100);
        end;
    end;
end;

local function clearChords() -- Line: 507
    -- upvalues: u15 (copy)
    u15.Mods = {};
    u15.Held = {};
    u15.Refs = {};
end;

local u101 = false;
local u102 = nil;
local u103 = {};

function u1.Context() -- Line: 519
    -- upvalues: u1 (copy), u2 (copy)
    for _, v in u1.ContextOrder do
        if u2[v] then
            return v;
        end;
    end;

    return "Lobby";
end;

function u1.IsContext(p104) -- Line: 528
    -- upvalues: u2 (copy)
    return u2[p104] == true;
end;

local function performing() -- Line: 532
    -- upvalues: u2 (copy)
    return (u2.Rhythm == true or u2.Improv == true) and true or u2.Calibration == true;
end;

local function lanesWanted() -- Line: 537
    -- upvalues: u1 (copy), u2 (copy)
    if u1.Mode then
        return not (u2.Menu and (u2.Practice and not u2.Calibration));
    end;

    return false;
end;

local function laneOf(p105, p106) -- Line: 547
    -- upvalues: u5 (copy), u1 (copy)
    local v107;

    if p105 == "Improv" then
        v107 = u5.Improv;
    else
        v107 = u5.Lanes;
    end;

    for i, v in v107 do
        if Enum.KeyCode[v] == p106 then
            return i;
        end;
    end;

    for i, v in u1.PadNames(p105) do
        if Enum.KeyCode[v] == p106 then
            return i;
        end;
    end;

    return nil;
end;

local function octaveDir(p108) -- Line: 563
    -- upvalues: u6 (copy), u1 (copy), laneOf (copy), u14 (copy), u15 (copy), u7 (copy), u5 (copy)
    if not (u6.On and (u1.Mode == "Improv" and laneOf("Improv", p108) == nil)) then
        return nil;
    end;

    if u14[p108] then
        local v109;

        if u15.Poly and u15.Enabled then
            v109 = true;

            for _, v in u1.PadNames("Improv") do
                if v == "ButtonL2" or v == "ButtonR2" then
                    v109 = false;
                    break;
                end;
            end;
        else
            v109 = false;
        end;

        if v109 then
            return nil;
        end;
    end;

    local v110 = u1.PadNames("Octave");

    for i, v in u7 do
        local v111 = u5.Octave[i];
        local v112 = v110[i];

        if v111 and Enum.KeyCode[v111] == p108 or v112 and Enum.KeyCode[v112] == p108 then
            return v;
        end;
    end;

    return nil;
end;

function u1.LanesLive() -- Line: 579
    -- upvalues: u101 (ref), u1 (copy), u2 (copy)
    local v113 = u101;

    if v113 then
        v113 = not (u1.HandsOff and not u2.Calibration);
    end;

    return v113;
end;

function u1.IsLaneKey(p114) -- Line: 584
    -- upvalues: u101 (ref), u1 (copy), laneOf (copy), octaveDir (copy), u14 (copy), u15 (copy)
    if not (u101 and u1.Mode) then
        return false;
    end;

    if laneOf(u1.Mode, p114) ~= nil or octaveDir(p114) ~= nil then
        return true;
    end;

    local v115;

    if u1.Mode == "Improv" and u14[p114] ~= nil then
        if not (u15.Poly and u15.Enabled) then
            return false;
        end;

        for _, v in u1.PadNames("Improv") do
            if v == "ButtonL2" or v == "ButtonR2" then
                return false;
            end;
        end;

        v115 = true;
    else
        v115 = false;
    end;

    return v115;
end;

local function guardPerformance(u116) -- Line: 595
    -- upvalues: u102 (ref), ProximityPromptService (copy), u2 (copy), GuiService (copy)
    pcall(function() -- Line: 596
        -- upvalues: u116 (copy), u102 (ref), ProximityPromptService (ref)
        if not u116 or u102 ~= nil then
            if not u116 and u102 ~= nil then
                ProximityPromptService.Enabled = u102;
                u102 = nil;
            end;

            return;
        end;

        u102 = ProximityPromptService.Enabled;
        ProximityPromptService.Enabled = false;
    end);

    if u116 and not u2.Menu then
        pcall(function() -- Line: 606
            -- upvalues: GuiService (ref)
            GuiService.SelectedObject = nil;
        end);
    end;
end;

local function releaseAll() -- Line: 613
    -- upvalues: u13 (ref), clearChords (copy), u6 (copy), u12 (copy), u1 (copy), u3 (ref)
    u13 = {};
    clearChords();
    table.clear(u6.At);
    table.clear(u6.Code);
    table.clear(u6.Pad);
    table.clear(u6.Touch);

    for i in table.clone(u12) do
        local string_match_ret, v117 = string.match(i, "^(%a+)(%d+)$");

        if string_match_ret then
            local v118 = tonumber(v117);
            local v119 = string_match_ret .. v118;

            if u12[v119] then
                u12[v119] = nil;
                u1.Released:Fire(string_match_ret, v118, workspace:GetServerTimeNow() - u3 * 0.5);
            end;
        end;
    end;
end;

local function handler(p120, p121, p122) -- Line: 628
    -- upvalues: u1 (copy), u101 (ref), UserInputService (copy), u2 (copy), u14 (copy), laneOf (copy), u15 (copy), octaveDir (copy), u6 (copy), u8 (copy), u13 (ref), u3 (ref), u11 (copy), chordRelease (copy), chordPress (copy)
    local Mode = u1.Mode;

    if not (Mode and u101) then
        return Enum.ContextActionResult.Pass;
    end;

    if UserInputService:GetFocusedTextBox() then
        return Enum.ContextActionResult.Pass;
    end;

    if u1.HandsOff and not u2.Calibration then
        return Enum.ContextActionResult.Sink;
    end;

    local KeyCode = p122.KeyCode;
    local v123 = string.match(p122.UserInputType.Name, "^Gamepad") ~= nil;

    if Mode == "Improv" and (u14[KeyCode] and laneOf(Mode, KeyCode) == nil) then
        local v124;

        if u15.Poly and u15.Enabled then
            v124 = true;

            for _, v in u1.PadNames("Improv") do
                if v == "ButtonL2" or v == "ButtonR2" then
                    v124 = false;
                    break;
                end;
            end;
        else
            v124 = false;
        end;

        if v124 or u15.Mods[KeyCode] then
            if p121 == Enum.UserInputState.Begin then
                u15.Mods[KeyCode] = true;
            elseif p121 == Enum.UserInputState.End or p121 == Enum.UserInputState.Cancel then
                u15.Mods[KeyCode] = nil;
            end;

            return Enum.ContextActionResult.Sink;
        end;
    end;

    local v125 = octaveDir(KeyCode);

    if v125 then
        if p121 == Enum.UserInputState.Begin then
            local At = u6.At;
            local Code = u6.Code;
            local Pad = u6.Pad;
            local os_clock_ret = os.clock();
            local v126;

            if v123 then
                v126 = p122.UserInputType;
            else
                v126 = nil;
            end;

            At[v125] = os_clock_ret;
            Code[v125] = KeyCode;
            Pad[v125] = v126;
        elseif p121 == Enum.UserInputState.End or p121 == Enum.UserInputState.Cancel then
            local Code = u6.Code;
            local Pad = u6.Pad;
            u6.At[v125] = nil;
            Code[v125] = nil;
            Pad[v125] = nil;
        end;

        return Enum.ContextActionResult.Sink;
    end;

    local v127 = laneOf(Mode, KeyCode);

    if not v127 then
        return Enum.ContextActionResult.Pass;
    end;

    if u8[KeyCode] then
        if p121 == Enum.UserInputState.End or p121 == Enum.UserInputState.Cancel then
            u13[KeyCode] = nil;
            u1.Release(Mode, v127);

            return Enum.ContextActionResult.Sink;
        end;

        local v128 = u13[KeyCode];

        if p121 == Enum.UserInputState.Begin then
            v128 = {
                Analog = false,
                Frames = 0,
                Pad = p122.UserInputType,
                Mode = Mode,
                Lane = v127,
                T0 = workspace:GetServerTimeNow() - u3 * 0.5
            };
            u13[KeyCode] = v128;
        elseif not v128 then
            return Enum.ContextActionResult.Sink;
        end;

        local Z = p122.Position.Z;

        if Z > 0 then
            v128.Analog = true;
            u11.Digital[v128.Pad] = nil;
        end;

        if v128.Analog then
            local v129, v130 = u1.TriggerLevels(v128.Mode);

            if v129 <= Z then
                u1.Press(v128.Mode, v128.Lane);
            elseif Z < v130 then
                u1.Release(v128.Mode, v128.Lane);
            end;
        elseif Mode == "Improv" and (p121 == Enum.UserInputState.Begin and u11.Digital[v128.Pad]) then
            u1.Press(Mode, v127, v128.T0);
        end;

        return Enum.ContextActionResult.Sink;
    end;

    if Mode == "Improv" and v123 then
        local v131;

        if u15.Poly and u15.Enabled then
            v131 = true;

            for _, v in u1.PadNames("Improv") do
                if v == "ButtonL2" or v == "ButtonR2" then
                    v131 = false;
                    break;
                end;
            end;
        else
            v131 = false;
        end;

        if v131 then
            if p121 == Enum.UserInputState.Begin then
                chordRelease(KeyCode);
                chordPress(KeyCode, v127);
            elseif p121 == Enum.UserInputState.End or p121 == Enum.UserInputState.Cancel then
                chordRelease(KeyCode);
            end;

            return Enum.ContextActionResult.Sink;
        end;
    end;

    if p121 == Enum.UserInputState.Begin then
        u1.Press(Mode, v127);
    elseif p121 == Enum.UserInputState.End or p121 == Enum.UserInputState.Cancel then
        u1.Release(Mode, v127);
    end;

    return Enum.ContextActionResult.Sink;
end;

local function bindLanes() -- Line: 712
    -- upvalues: ContextActionService (copy), u101 (ref), u1 (copy), u2 (copy), u5 (copy), u15 (copy), u6 (copy), handler (copy)
    ContextActionService:UnbindAction("JBS_Lanes");
    u101 = false;
    local Mode = u1.Mode;

    if Mode then
        local v132;

        if u1.Mode then
            v132 = not (u2.Menu and (u2.Practice and not u2.Calibration));
        else
            v132 = false;
        end;

        if v132 then
            local u133 = {};
            local u134 = {};

            local function add(u135) -- Line: 720
                -- upvalues: u134 (copy), u133 (copy)
                local success, result = pcall(function() -- Line: 721
                    -- upvalues: u135 (copy)
                    return Enum.KeyCode[u135];
                end);

                if success and (result and not u134[result]) then
                    u134[result] = true;
                    table.insert(u133, result);
                end;
            end;

            local v136;

            if Mode == "Improv" then
                v136 = u5.Improv;
            else
                v136 = u5.Lanes;
            end;

            for _, v in v136 do
                local success, result = pcall(function() -- Line: 721
                    -- upvalues: v (copy)
                    return Enum.KeyCode[v];
                end);

                if success and (result and not u134[result]) then
                    u134[result] = true;
                    table.insert(u133, result);
                end;
            end;

            for _, v in u1.PadNames(Mode) do
                local success, result = pcall(function() -- Line: 721
                    -- upvalues: v (copy)
                    return Enum.KeyCode[v];
                end);

                if success and (result and not u134[result]) then
                    u134[result] = true;
                    table.insert(u133, result);
                end;
            end;

            if Mode == "Improv" then
                local v137;

                if u15.Poly and u15.Enabled then
                    v137 = true;

                    for _, v in u1.PadNames("Improv") do
                        if v == "ButtonL2" or v == "ButtonR2" then
                            v137 = false;
                            break;
                        end;
                    end;
                else
                    v137 = false;
                end;

                if v137 then
                    local u138 = "ButtonL2";
                    local success, result = pcall(function() -- Line: 721
                        -- upvalues: u138 (copy)
                        return Enum.KeyCode[u138];
                    end);

                    if success and (result and not u134[result]) then
                        u134[result] = true;
                        table.insert(u133, result);
                    end;

                    local u139 = "ButtonR2";
                    local success2, result2 = pcall(function() -- Line: 721
                        -- upvalues: u139 (copy)
                        return Enum.KeyCode[u139];
                    end);

                    if success2 and (result2 and not u134[result2]) then
                        u134[result2] = true;
                        table.insert(u133, result2);
                    end;
                end;
            end;

            if Mode == "Improv" and u6.On then
                for i = 1, 2 do
                    local u140 = u5.Octave[i];
                    local success, result = pcall(function() -- Line: 721
                        -- upvalues: u140 (copy)
                        return Enum.KeyCode[u140];
                    end);

                    if success and (result and not u134[result]) then
                        u134[result] = true;
                        table.insert(u133, result);
                    end;

                    local u141 = u1.PadNames("Octave")[i];
                    local success2, result2 = pcall(function() -- Line: 721
                        -- upvalues: u141 (copy)
                        return Enum.KeyCode[u141];
                    end);
                    local v142;

                    if success2 and (result2 and not u134[result2]) then
                        u134[result2] = true;
                        table.insert(u133, result2);
                        v142 = i;
                    else
                        v142 = i;
                    end;
                end;
            end;

            u101 = true;
            ContextActionService:BindActionAtPriority("JBS_Lanes", handler, false, Enum.ContextActionPriority.High.Value + 50, table.unpack(u133));
        end;
    end;
end;

function u1.SetImprovOctave(p143) -- Line: 753
    -- upvalues: u6 (copy), u1 (copy)
    local v144 = p143 == true;

    if u6.On ~= v144 then
        u6.On = v144;
        table.clear(u6.At);
        table.clear(u6.Touch);

        if u1.Mode == "Improv" then
            u1.SetMode("Improv");
        end;
    end;
end;

function u1.OctaveShift() -- Line: 767
    -- upvalues: u6 (copy), u1 (copy), u2 (copy), u7 (copy), UserInputService (copy), Octave (copy)
    if u6.On then
        if not (u1.HandsOff and not u2.Calibration) then
            local v145 = {};

            for _, v in u7 do
                local v146 = u6.At[v];
                local u147 = u6.Code[v];

                if v146 and u147 then
                    local success, result = pcall(function() -- Line: 776
                        -- upvalues: u6 (ref), v (copy), UserInputService (ref), u147 (copy)
                        if u6.Pad[v] then
                            return UserInputService:IsGamepadButtonDown(u6.Pad[v], u147);
                        end;

                        return UserInputService:IsKeyDown(u147);
                    end);

                    if success and result == false then
                        local Code = u6.Code;
                        local Pad = u6.Pad;
                        u6.At[v] = nil;
                        Code[v] = nil;
                        Pad[v] = nil;
                        v146 = nil;
                    end;
                end;

                local v148 = u6.Touch[v];

                if not (v148 and (v146 == nil or v146 < v148)) then
                    v148 = v146;
                end;

                v145[v] = v148;
            end;

            return Octave.From(v145[1], v145[-1]);
        end;
    end;

    return 0;
end;

function u1.SetOctaveTouch(p149, p150) -- Line: 797
    -- upvalues: u6 (copy), u1 (copy), u2 (copy)
    if p149 ~= 1 and p149 ~= -1 then
        return;
    end;

    local Touch = u6.Touch;
    local v151;

    if p150 and u6.On then
        if u1.HandsOff and not u2.Calibration then
            v151 = nil;
        else
            v151 = os.clock();
        end;
    else
        v151 = nil;
    end;

    Touch[p149] = v151;
end;

function u1.OctaveOn() -- Line: 805
    -- upvalues: u6 (copy)
    return u6.On;
end;

local function refreshContextActions() -- Line: 810
    -- upvalues: u1 (copy), u103 (copy), ContextActionService (copy)
    local v152 = u1.Context();

    for i, v in u103 do
        local v153 = v.Context == v152;

        if v153 and not v.Bound then
            v.Bound = true;
            ContextActionService:BindActionAtPriority(i, v.Fn, false, v.Priority, table.unpack(v.Codes));
        elseif not v153 and v.Bound then
            v.Bound = false;
            ContextActionService:UnbindAction(i);
        end;
    end;
end;

local u154 = "Lobby";

local function contextsChanged() -- Line: 825
    -- upvalues: u101 (ref), u1 (copy), u2 (copy), releaseAll (copy), bindLanes (copy), guardPerformance (copy), refreshContextActions (copy), u154 (ref)
    local v155 = u101;
    local v156;

    if u1.Mode then
        v156 = not (u2.Menu and (u2.Practice and not u2.Calibration));
    else
        v156 = false;
    end;

    if v156 ~= v155 then
        if v155 then
            releaseAll();
        end;

        bindLanes();
    end;

    guardPerformance(((u2.Rhythm == true or u2.Improv == true) and true or u2.Calibration == true) and u101);
    refreshContextActions();
    local v157 = u1.Context();

    if v157 ~= u154 then
        u154 = v157;
        u1.ContextChanged:Fire(v157, table.clone(u2));
    end;
end;

function u1.SetContext(p158, p159, p160) -- Line: 843
    -- upvalues: u1 (copy), u2 (copy), contextsChanged (copy)
    if p158 == u1 then
        p158 = p159;
        p159 = p160;
    end;

    if type(p158) ~= "string" or (p158 == "Lobby" or (p158 == "Rhythm" or (p158 == "Improv" or not table.find(u1.ContextOrder, p158)))) then
        return false;
    end;

    local v161 = p159 == true;

    if u2[p158] == true == v161 then
        return true;
    end;

    u2[p158] = v161 and true or nil;
    contextsChanged();

    return true;
end;

function u1.BindContextAction(p162, p163, p164, p165, ...) -- Line: 860
    -- upvalues: u103 (copy), ContextActionService (copy), refreshContextActions (copy)
    if u103[p162] and u103[p162].Bound then
        ContextActionService:UnbindAction(p162);
    end;

    u103[p162] = {
        Bound = false,
        Context = p163,
        Fn = p164,
        Codes = { ... },
        Priority = p165 or Enum.ContextActionPriority.Medium.Value
    };
    refreshContextActions();
end;

function u1.UnbindContextAction(p166) -- Line: 868
    -- upvalues: u103 (copy), ContextActionService (copy)
    local v167 = u103[p166];

    if v167 and v167.Bound then
        ContextActionService:UnbindAction(p166);
    end;

    u103[p166] = nil;
end;

function u1.SetMode(p168) -- Line: 877
    -- upvalues: ContextActionService (copy), u101 (ref), releaseAll (copy), u1 (copy), u2 (copy), bindLanes (copy), contextsChanged (copy)
    ContextActionService:UnbindAction("JBS_Lanes");
    u101 = false;
    releaseAll();
    u1.Mode = p168;
    u2.Rhythm = p168 == "Rhythm" and true or nil;
    u2.Improv = p168 == "Improv" and true or nil;
    bindLanes();
    contextsChanged();
end;

function u1.SetHandsOff(p169) -- Line: 891
    -- upvalues: u1 (copy), releaseAll (copy)
    local v170 = p169 == true;

    if u1.HandsOff == v170 then
        return;
    end;

    releaseAll();
    u1.HandsOff = v170;
end;

local function detect(p171) -- Line: 900
    -- upvalues: u4 (ref), u11 (copy), u1 (copy)
    local v172 = p171 == Enum.UserInputType.Touch and "Touch" or (p171.Name:match("^Gamepad") and "Gamepad" or ((p171 == Enum.UserInputType.Keyboard or p171.Name:match("^Mouse")) and "Keyboard" or u4));

    if v172 ~= u4 then
        u4 = v172;

        if v172 == "Gamepad" then
            u11.PlayStation = nil;
        end;

        u1.DeviceChanged:Fire(v172);
    end;
end;

function u1.Start() -- Line: 918
    -- upvalues: RunService (copy), u3 (ref), u13 (ref), pollTriggers (copy), UserInputService (copy), u4 (ref), detect (copy), u15 (copy), u1 (copy)
    RunService.Heartbeat:Connect(function(p173) -- Line: 919
        -- upvalues: u3 (ref), u13 (ref), pollTriggers (ref)
        u3 = math.clamp(p173, 0.004166666666666667, 0.1);

        if next(u13) then
            pollTriggers();
        end;
    end);

    if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
        u4 = "Touch";
    elseif UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
        u4 = "Gamepad";
    end;

    UserInputService.LastInputTypeChanged:Connect(detect);
    pcall(function() -- Line: 932
        -- upvalues: u15 (ref), u1 (ref)
        local Settings = require(script.Parent.Parent.Core.Settings);
        u15.Enabled = Settings.Get().PadChords ~= false;
        Settings.Changed:Connect(function(p174, p175) -- Line: 935
            -- upvalues: u15 (ref), u1 (ref)
            if p175 and p175.PadChords then
                u15.Enabled = p174.PadChords ~= false;

                if u1.Mode == "Improv" then
                    u1.SetMode("Improv");
                end;
            end;
        end);
    end);
end;

return u1;