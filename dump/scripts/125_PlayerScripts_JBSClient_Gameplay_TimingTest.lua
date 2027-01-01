-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GuiService = game:GetService("GuiService");
local ContextActionService = game:GetService("ContextActionService");
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local UITheme = require(Shared.UITheme);
local TimingFit = require(Shared.TimingFit);
local Core = script.Parent.Parent.Core;
local Clock = require(Core.Clock);
local Settings = require(Core.Settings);
local AudioEngine = require(script.Parent.Parent.Audio.AudioEngine);
local Input = require(script.Parent.Input);
local HitTiming = require(script.Parent.HitTiming);
local u1 = {};
local Color = UITheme.Color;
local u2 = {
    Listen = true,
    Watch = true,
    Check = true
};
local u3 = {
    Listen = 1,
    Watch = 2,
    Check = 3
};
local u4 = {
    Listen = true,
    Check = true
};
local u5 = { "Kick", "Claves", "HatClosed" };
local u6 = {
    Listen = 1,
    Watch = 1.8,
    Check = 1.8
};
u1.DeviceNames = {
    KeyboardMouse = "Keyboard & mouse",
    Gamepad = "Controller",
    Touch = "Touch screen"
};
local u7 = {
    Keyboard = "Press any letter key or Space, or click.",
    Gamepad = "Press %s or any lane button.",
    Touch = "Tap anywhere on the screen."
};
local u8 = {
    Listen = "Tap along with the drum, right on every beat.",
    Watch = "No sound now. Tap when each note lands on the line.",
    Check = "Now both together. Hit every note.",
    Again = "Nearly there. Play it once more."
};
local u9 = {
    Twice = {
        Listen = "Tap once for every BOOM of the drum, not twice.",
        Other = "Tap once for every note, not twice."
    },
    OffBeat = {
        Listen = "Tap right on the BOOM, not between. If you are, your headphones are very late: try the speaker or a wired pair.",
        Other = "You\'re tapping between the notes. Tap when a note touches the line."
    },
    Few = {
        Listen = "We didn\'t get enough taps. Tap on every beat you hear.",
        Other = "We didn\'t get enough taps. Tap on every note."
    },
    Uneven = {
        Listen = "Those taps were a bit uneven, so nothing was set. Let\'s do that part again.",
        Other = "Those taps were a bit uneven, so nothing was set. Let\'s do that part again."
    },
    Unsure = {
        Listen = "Those hits didn\'t match the first two parts, so nothing was set. Let\'s start over.",
        Other = "Those hits didn\'t match the first two parts, so nothing was set. Let\'s start over."
    },
    Sound = {
        Listen = "The drums didn\'t play right. Try again in a moment.",
        Other = "The drums didn\'t play right. Try again in a moment."
    }
};
local u10 = nil;

local function label(p11, p12, p13, p14, p15, p16) -- Line: 83
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p12;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p13;
    TextLabel.TextSize = p14;
    TextLabel.TextColor3 = p15;
    TextLabel.TextWrapped = true;
    TextLabel.Text = "";
    TextLabel.ZIndex = p16 or 3;
    TextLabel.Parent = p11;

    return TextLabel;
end;

local function box(p17, p18, p19, p20, p21) -- Line: 97
    local Frame = Instance.new("Frame");
    Frame.Name = p18;
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p19;
    Frame.ZIndex = p20 or 2;
    Frame.Parent = p17;

    if p21 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = p21;
        UICorner.Parent = Frame;
    end;

    return Frame;
end;

local function line(p22, p23, p24, p25) -- Line: 112
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p23;
    UIStroke.Thickness = p24;
    UIStroke.Transparency = p25 or 0;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = p22;

    return UIStroke;
end;

local function button(p26, p27, p28, p29, u30) -- Line: 122
    -- upvalues: UITheme (copy), Color (copy), u10 (ref), AudioEngine (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p27;
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = p29;
    TextButton.FontFace = UITheme.Font.BodyBold;
    TextButton.TextSize = 18;
    TextButton.TextColor3 = Color.Cream;
    TextButton.Text = p28;
    TextButton.ZIndex = 6;
    TextButton.Visible = false;
    TextButton.Parent = p26;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UITheme.Radius.Medium;
    UICorner.Parent = TextButton;
    local Brass = Color.Brass;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Brass;
    UIStroke.Thickness = 1.5;
    UIStroke.Transparency = 0.35;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = TextButton;
    TextButton.Activated:Connect(function() -- Line: 138
        -- upvalues: u10 (ref), AudioEngine (ref), u30 (copy)
        if u10 and (u10.HoldTo and os.clock() < u10.HoldTo) then
            return;
        end;

        AudioEngine.PlayUI("Click");
        u30();
    end);

    return TextButton;
end;

local function place() -- Line: 266
    -- upvalues: u10 (ref), GuiService (copy), u2 (copy)
    local U = u10.U;
    local AbsoluteSize = U.Gui.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local math_min_ret = math.min(AbsoluteSize.X / 1280, AbsoluteSize.Y / 720);
    local math_clamp_ret = math.clamp(math_min_ret, 0.8, 1.5);
    U.Scale.Scale = math_clamp_ret;
    local v31 = AbsoluteSize / math_clamp_ret;
    local v32 = v31.Y < 520;
    local math_max_ret = math.max(14, GuiService.TopbarInset.Max.Y / math_clamp_ret + 6);
    local v33 = v31.X - (v32 and 54 or 16) * 2;
    local v34 = v31.Y - math_max_ret - 14;
    local v35 = u2[u10.Stage] == true;
    local v36 = v33 < 600;
    local math_min_ret2 = math.min(v33, v36 and 480 or (v35 and 860 or 620));
    local math_floor_ret = math.floor(math_min_ret2);
    local v37;

    if v36 then
        v37 = v35 and 780 or 470;
    else
        v37 = v35 and 500 or 420;
    end;

    local math_min_ret3 = math.min(v34, v37);
    local math_floor_ret2 = math.floor(math_min_ret3);
    U.Card.Size = UDim2.fromOffset(math_floor_ret, math_floor_ret2);
    U.Card.Position = UDim2.fromOffset(math.floor((v31.X - math_floor_ret) / 2 * math_clamp_ret), (math.floor((math_max_ret + (v34 - math_floor_ret2) / 2) * math_clamp_ret)));
    local v38 = v32 and 14 or 20;
    v38 = v38;
    local u39 = math_floor_ret - v38 * 2;
    local v40;

    if v35 then
        v40 = u10.Stage ~= "Listen";
    else
        v40 = v35;
    end;

    U.Track.Visible = v40;
    local v41;

    if v35 then
        v41 = not v40;
    else
        v41 = v35;
    end;

    U.Pad.Visible = v41;
    local u42;

    if v35 and not v36 then
        local math_clamp_ret2 = math.clamp(math_floor_ret * 0.36, 210, 300);
        local math_floor_ret3 = math.floor(math_clamp_ret2);
        local Track = U.Track;
        local Track2 = U.Track;
        local UDim2_fromOffset_ret = UDim2.fromOffset(v38, v38);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(math_floor_ret3, math_floor_ret2 - v38 * 2);
        Track.Position = UDim2_fromOffset_ret;
        Track2.Size = UDim2_fromOffset_ret2;
        local math_min_ret4 = math.min(math_floor_ret3, math_floor_ret2 - v38 * 2, 220);
        local Pad = U.Pad;
        local Pad2 = U.Pad;
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(v38 + math.floor((math_floor_ret3 - math_min_ret4) / 2), (math.floor((math_floor_ret2 - math_min_ret4) / 2)));
        local UDim2_fromOffset_ret4 = UDim2.fromOffset(math_min_ret4, math_min_ret4);
        Pad.Position = UDim2_fromOffset_ret3;
        Pad2.Size = UDim2_fromOffset_ret4;
        u42 = v38 + math_floor_ret3 + 22;
        u39 = math_floor_ret - v38 * 2 - math_floor_ret3 - 22;
    end;

    local v43;

    if v35 and not v36 then
        v43 = Enum.TextXAlignment.Left;
    else
        v43 = Enum.TextXAlignment.Center;
    end;

    for _, v in {
        U.Title,
        U.Big,
        U.Body,
        U.Note
    } do
        v.TextXAlignment = v43;
    end;

    local u44 = v38;

    local function put(p45, p46, p47) -- Line: 303
        -- upvalues: u42 (ref), u44 (ref), u39 (ref)
        local UDim2_fromOffset_ret = UDim2.fromOffset(u42, u44);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(u39, p46);
        p45.Position = UDim2_fromOffset_ret;
        p45.Size = UDim2_fromOffset_ret2;
        u44 = u44 + (p46 + (p47 or 0));
    end;

    local Title = U.Title;
    local UDim2_fromOffset_ret = UDim2.fromOffset(u42, u44);
    local UDim2_fromOffset_ret2 = UDim2.fromOffset(u39, 22);
    Title.Position = UDim2_fromOffset_ret;
    Title.Size = UDim2_fromOffset_ret2;
    u44 = u44 + (22 + (v32 and 4 or 8 or 0));

    for i, v in U.Chips do
        local v48 = (math.min(u39, 330) - 16) / 3;
        local math_floor_ret3 = math.floor(v48);
        local v49;

        if v43 == Enum.TextXAlignment.Left then
            v49 = u42;
        else
            v49 = u42 + math.floor((u39 - math_floor_ret3 * 3 - 16) / 2);
        end;

        local Frame = v.Frame;
        local Frame2 = v.Frame;
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(v49 + (i - 1) * (math_floor_ret3 + 8), u44);
        local UDim2_fromOffset_ret4 = UDim2.fromOffset(math_floor_ret3, 26);
        Frame.Position = UDim2_fromOffset_ret3;
        Frame2.Size = UDim2_fromOffset_ret4;
    end;

    u44 = u44 + ((v32 and 6 or 14) + 26);
    U.Big.TextSize = v32 and 28 or 34;
    local Big = U.Big;
    local v50 = v32 and 30 or 38;
    local UDim2_fromOffset_ret3 = UDim2.fromOffset(u42, u44);
    local UDim2_fromOffset_ret4 = UDim2.fromOffset(u39, v50);
    Big.Position = UDim2_fromOffset_ret3;
    Big.Size = UDim2_fromOffset_ret4;
    u44 = u44 + (v50 + (v32 and 2 or 6 or 0));
    local v51 = math_floor_ret2 - v38;
    local v52 = {};

    for _, v in { U.Go, U.Second, U.Cancel } do
        if v.Visible then
            table.insert(v52, v);
        end;
    end;

    local v53 = (u39 - (#v52 - 1) * 12) / math.max(1, #v52);
    local math_min_ret4 = math.min(190, v53);
    local math_floor_ret3 = math.floor(math_min_ret4);
    local v54;

    if v43 == Enum.TextXAlignment.Left then
        v54 = u42;
    else
        v54 = u42 + math.floor((u39 - #v52 * math_floor_ret3 - (#v52 - 1) * 12) / 2);
    end;

    for i, v in v52 do
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(v54 + (i - 1) * (math_floor_ret3 + 12), v51 - 56);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(math_floor_ret3, 56);
        v.Position = UDim2_fromOffset_ret5;
        v.Size = UDim2_fromOffset_ret6;
    end;

    local v55 = v51 - 68;
    U.Note.Visible = U.Note.Text ~= "";

    if U.Note.Visible then
        local v56 = v35 and 20 or 40;
        local v57 = v55 - v56;
        local Note = U.Note;
        local Note2 = U.Note;
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(u42, v57);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(u39, v56);
        Note.Position = UDim2_fromOffset_ret5;
        Note2.Size = UDim2_fromOffset_ret6;
        v55 = v57 - 8;
    end;

    U.Bar.Visible = u10.Stage == "Check";

    if U.Bar.Visible then
        local v58 = v55 - 34;
        local Bar = U.Bar;
        local Bar2 = U.Bar;
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(u42, v58);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(u39, 34);
        Bar.Position = UDim2_fromOffset_ret5;
        Bar2.Size = UDim2_fromOffset_ret6;
        v55 = v58 - 10;
    end;

    U.Progress.Visible = v35;

    if v35 then
        local v59 = v55 - 10;
        local Progress = U.Progress;
        local Progress2 = U.Progress;
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(u42, v59);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(u39, 10);
        Progress.Position = UDim2_fromOffset_ret5;
        Progress2.Size = UDim2_fromOffset_ret6;
        v55 = v59 - 10;
    end;

    if v35 and v36 then
        local Body = U.Body;
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(u42, u44);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(u39, 74);
        Body.Position = UDim2_fromOffset_ret5;
        Body.Size = UDim2_fromOffset_ret6;
        u44 = u44 + 84;
        local math_max_ret2 = math.max(120, v55 - u44);
        local Track = U.Track;
        local Track2 = U.Track;
        local UDim2_fromOffset_ret7 = UDim2.fromOffset(u42, u44);
        local UDim2_fromOffset_ret8 = UDim2.fromOffset(u39, math_max_ret2);
        Track.Position = UDim2_fromOffset_ret7;
        Track2.Size = UDim2_fromOffset_ret8;
        local math_min_ret5 = math.min(u39, math_max_ret2, 240);
        local Pad = U.Pad;
        local Pad2 = U.Pad;
        local UDim2_fromOffset_ret9 = UDim2.fromOffset(u42 + math.floor((u39 - math_min_ret5) / 2), u44 + math.floor((math_max_ret2 - math_min_ret5) / 2));
        local UDim2_fromOffset_ret10 = UDim2.fromOffset(math_min_ret5, math_min_ret5);
        Pad.Position = UDim2_fromOffset_ret9;
        Pad2.Size = UDim2_fromOffset_ret10;
    else
        local Body = U.Body;
        local math_max_ret2 = math.max(40, v55 - u44);
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(u42, u44);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(u39, math_max_ret2);
        Body.Position = UDim2_fromOffset_ret5;
        Body.Size = UDim2_fromOffset_ret6;
        u44 = u44 + (math_max_ret2 + 0);
    end;

    u10.TrackH = U.Track.Size.Y.Offset;
    u10.HitY = u10.TrackH - math.clamp(u10.TrackH * 0.2, 46, 70);
    U.Hit.Position = UDim2.fromOffset(0, u10.HitY);
    U.Word.Position = UDim2.new(0.5, 0, 0, u10.HitY + 16);
end;

local function signed(p60) -- Line: 367
    return p60 == 0 and "0 ms" or string.format("%+d ms", p60);
end;

local function page(p61, p62, p63, p64, p65) -- Line: 372
    -- upvalues: u10 (ref), u2 (copy), u3 (copy), Color (copy), place (copy), Input (copy), GuiService (copy)
    local U = u10.U;
    local v66;

    if u2[u10.Stage] == true then
        v66 = not u2[p61];
    else
        v66 = false;
    end;

    u10.Stage = p61;
    local v67;

    if v66 then
        v67 = os.clock() + 1;
    else
        v67 = nil;
    end;

    u10.HoldTo = v67;
    local Body = U.Body;
    local Note = U.Note;
    U.Big.Text = p62;
    Body.Text = p63;
    Note.Text = p64 or "";

    for i, v in {
        Go = U.Go,
        Second = U.Second,
        Cancel = U.Cancel
    } do
        local v68 = p65[i];
        v.Visible = v68 ~= nil;

        if v68 then
            v.Text = v68;
        end;
    end;

    local v69 = u3[p61] or (p61 == "Result" and 4 or (u10.FailedStep and u3[u10.FailedStep] or 0));

    for i, v in U.Chips do
        local v70 = i == v69;
        local v71;

        if i < v69 then
            v71 = Color.EmeraldBright;
        elseif v70 then
            v71 = Color.Brass;
        else
            v71 = Color.CharcoalLift;
        end;

        v.Frame.BackgroundColor3 = v71;
        local v72;

        if v70 then
            v72 = Color.Black;
        elseif i < v69 then
            v72 = Color.Cream;
        else
            v72 = Color.CreamDim;
        end;

        v.Label.TextColor3 = v72;
    end;

    for _, v in U.Ticks do
        v.BackgroundTransparency = 1;
    end;

    for _, v in U.Notes do
        v.BackgroundTransparency = 1;
    end;

    U.Word.Text = "";
    U.Fill.Size = UDim2.fromScale(0, 1);
    place();
    local u73 = u2[p61] == true;
    Input.SetMode(u73 and "Rhythm" or nil);
    GuiService.SelectedObject = nil;

    local function ready() -- Line: 403
        -- upvalues: U (copy), u73 (copy), Input (ref), GuiService (ref)
        for _, v in { U.Go, U.Second, U.Cancel } do
            v.BackgroundTransparency = 0;
            v.TextTransparency = 0;
        end;

        if not u73 and Input.DeviceKind() == "Gamepad" then
            local v74;

            if U.Go.Visible then
                v74 = U.Go;
            elseif U.Second.Visible then
                v74 = U.Second;
            else
                v74 = U.Cancel;
            end;

            GuiService.SelectedObject = v74;
        end;
    end;

    if not v66 then
        ready();

        return;
    end;

    for _, v in { U.Go, U.Second, U.Cancel } do
        v.BackgroundTransparency = 0.6;
        v.TextTransparency = 0.6;
    end;

    local u75 = u10;
    local HoldTo = u10.HoldTo;
    task.delay(1, function() -- Line: 420
        -- upvalues: u10 (ref), u75 (copy), HoldTo (copy), ready (copy)
        if u10 == u75 and u75.HoldTo == HoldTo then
            u75.HoldTo = nil;
            ready();
        end;
    end);
end;

local function device() -- Line: 428
    -- upvalues: Settings (copy), Input (copy)
    return Settings.DeviceKey(Input.DeviceKind()) or "KeyboardMouse";
end;

local function fail(p76) -- Line: 432
    -- upvalues: u10 (ref), u9 (copy), page (copy)
    u10.FailedStep = u10.Stage;
    local v77 = u9[p76];
    u10.Failed = p76;
    local v78;

    if u10.FailedStep == "Listen" then
        v78 = v77.Listen;
    else
        v78 = v77.Other;
    end;

    page("Problem", "Let\'s try that again", v78, "", {
        Go = "Try again",
        Cancel = "Cancel",
        Second = u10.FailedStep == "Listen" and "I can\'t hear it" or nil
    });
end;

local function begin(p79) -- Line: 442
    -- upvalues: u10 (ref), Clock (copy), u6 (copy), AudioEngine (copy), Input (copy), u7 (copy), u8 (copy), page (copy)
    u10.Taps = {};
    u10.Beats = 0;
    u10.Dead = {};
    u10.DeadN = 0;
    u10.NextBeat = 1;
    u10.NextHat = 1;
    u10.HitOf = {};
    u10.Tick = 0;
    u10.Ticked = 0;
    u10.LastTap = (-1 / 0);
    u10.OtherDev = false;
    u10.Filled = 0;
    u10.Shown = 0;
    u10.Rate = 0;
    local v80 = Clock.ServerNow();
    local v81 = u6[p79];
    local v82 = AudioEngine.BandLead() + 0.4;
    u10.First = v80 + math.max(v81, v82);
    local v83 = Input.DeviceKind();
    local v84;

    if v83 == "Gamepad" then
        v84 = string.format("Press %s or any lane button.", Input.PadLabel("ButtonA"));
    else
        v84 = u7[v83] or "Press any letter key or Space, or click.";
    end;

    local v85 = p79 == "Check" and u10.FirstOff and "Nearly there. Play it once more." or u8[p79];
    page(p79, p79 == "Check" and "PLAY" or string.upper(p79), v85 .. "\n" .. v84, "Get ready...", {
        Cancel = "Cancel",
        Second = p79 == "Listen" and "I can\'t hear it" or nil
    });
end;

local function u87() -- Line: 458
    -- upvalues: u10 (ref), u1 (copy), AudioEngine (copy), page (copy)
    local Judge = u10.Judge;
    local Visual = u10.Visual;
    local v86 = { string.format("%s: %s", u1.DeviceNames[u10.Dev], Judge == 0 and "0 ms" or string.format("%+d ms", Judge)), "Your hits now count when you feel the beat." };

    if math.abs(Visual) >= 10 then
        local string_format = string.format;
        local math_abs_ret = math.abs(Visual);
        table.insert(v86, string_format("The notes come %d ms %s too, so they land with the sound.", math_abs_ret, Visual < 0 and "later" or "earlier"));
    end;

    if Judge >= 290 then
        table.insert(v86, "These headphones or speakers are very late. A wired pair will feel better.");
    elseif Judge > 120 and AudioEngine.DeviceTag() == "pc" then
        table.insert(v86, "With a delay this long your own part plays on the band\'s beat.");
    end;

    page("Result", "LOCKED IN", table.concat(v86, "\n"), "New headphones or speakers? Set it again.", {
        Go = "Save",
        Second = "Try again",
        Cancel = "Cancel"
    });
end;

local function finish(p88) -- Line: 473
    -- upvalues: u10 (ref), begin (copy), TimingFit (copy), u87 (copy), fail (copy)
    u10.Fits[u10.Stage] = p88;

    if u10.Stage == "Listen" then
        begin("Watch");

        return;
    end;

    if u10.Stage ~= "Watch" then
        u10.Off = p88.Center;
        local v89 = TimingFit.Play(u10, p88.Center);

        if v89 == "Again" then
            begin("Check");

            return;
        end;

        if v89 == "Done" then
            u87();

            return;
        end;

        fail("Unsure");

        return;
    end;

    local v90, v91 = TimingFit.Values(u10.Fits.Listen and u10.Fits.Listen.Center, p88.Center);
    u10.Judge = v90;
    u10.Visual = v91;
    u10.Heard = u10.Fits.Listen ~= nil;
    u10.FirstOff = nil;
    begin("Check");
end;

local function tap(p92) -- Line: 495
    -- upvalues: u10 (ref), u2 (copy), Settings (copy), Input (copy), TimingFit (copy), UITheme (copy)
    if not (u10 and (u2[u10.Stage] and p92 - u10.LastTap >= 0.06)) then
        return;
    end;

    u10.LastTap = p92;
    local v93 = Settings.DeviceKey(Input.DeviceKind()) or "KeyboardMouse";

    if u10.Dev and v93 ~= u10.Dev then
        u10.OtherDev = true;

        return;
    end;

    u10.PulseAt = os.clock();
    local v94, v95 = TimingFit.Place(p92 - (u10.Stage ~= "Check" and 0 or u10.Judge / 1000), u10.First);
    local v96 = v94 - TimingFit.CountIn;

    if v96 < 1 or u10.Dead[v96] then
        return;
    end;

    u10.Dev = v93;
    table.insert(u10.Taps, {
        K = v96,
        D = v95,
        T = p92
    });

    if u10.Stage == "Check" and not u10.HitOf[v96] then
        u10.HitOf[v96] = true;
        local U = u10.U;
        u10.Tick = u10.Tick % 28 + 1;
        u10.Ticked = math.min(28, u10.Ticked + 1);
        U.Ticks[u10.Tick].Position = UDim2.fromScale(math.clamp(0.5 + v95 / 0.3, 0.01, 0.99), 0.5);
        local math_floor_ret = math.floor(v95 * 1000 + 0.5);
        local v97 = UITheme.JudgeColors(Settings.Get().ColorBlind);
        local v98 = math.abs(math_floor_ret) <= 30 and "PERFECT" or (math_floor_ret < 0 and "EARLY" or "LATE");
        local Word = U.Word;
        local v99;

        if v98 == "PERFECT" then
            v99 = v98;
        else
            v99 = string.format("%s  %s", v98, math_floor_ret == 0 and "0 ms" or string.format("%+d ms", math_floor_ret));
        end;

        Word.Text = v99;
        local v100;

        if v98 == "PERFECT" then
            v100 = v97.Perfect;
        elseif math_floor_ret < 0 then
            v100 = v97.Early;
        else
            v100 = v97.Late;
        end;

        U.Word.TextColor3 = v100;

        for i, v in U.Ticks do
            local v101 = (u10.Tick - i) % 28;
            v.BackgroundTransparency = v101 >= u10.Ticked and 1 or math.min(0.75, v101 * 0.06);
        end;
    end;
end;

local function groove() -- Line: 536
    -- upvalues: AudioEngine (copy), u10 (ref), TimingFit (copy), Clock (copy)
    local v102 = AudioEngine.MixerNow() + math.max(0.35, AudioEngine.BandLead());

    while true do
        local v103 = u10.First + (u10.NextBeat - 1) * TimingFit.Beat + Clock.MixerOffset;

        if v102 < v103 then
            break;
        end;

        local v104 = u10.NextBeat - TimingFit.CountIn;
        local v105 = AudioEngine.ColdStarts();
        local v106 = AudioEngine.Hit("Claves", v103, 0.25, u10.NextBeat % 4 == 1 and 0.9 or 0.7, "UI", 1, 1);
        local v107 = AudioEngine.Hit("Kick", v103, 0.5, 0.9, "UI", 1, 0.75);

        if (u10.Stage == "Listen" or u10.Heard) and (v106 == nil and v107 == nil or AudioEngine.ColdStarts() ~= v105) then
            u10.Dead[v104] = true;

            if v104 >= 1 then
                local v108 = u10;
                v108.DeadN = v108.DeadN + 1;
            end;
        end;

        local v109 = u10;
        v109.NextBeat = v109.NextBeat + 1;
    end;

    while true do
        local v110 = u10.First + (u10.NextHat - 1) * TimingFit.Beat / 2 + Clock.MixerOffset;

        if v102 < v110 then
            break;
        end;

        AudioEngine.Hit("HatClosed", v110, 0.14, u10.NextHat % 2 == 1 and 0.5 or 0.42, "UI", 1, 0.6);
        local v111 = u10;
        v111.NextHat = v111.NextHat + 1;
    end;
end;

local function drawNotes(p112) -- Line: 568
    -- upvalues: u10 (ref), Settings (copy), TimingFit (copy), Color (copy)
    local U = u10.U;
    local v113 = p112 + (u10.Stage ~= "Check" and 0 or u10.Visual / 1000);
    local v114 = Settings.Get().NoteSpeed or 1.5;
    local v115 = 1.6 / math.max(0.5, v114);
    local math_clamp_ret = math.clamp(v115, 0.6, 1.6);
    local v116 = u10.HitY / math_clamp_ret;
    local v117 = math.floor((v113 - 0.2 - u10.First) / TimingFit.Beat) + 1;
    local math_max_ret = math.max(1, v117);

    for i = math_max_ret, math_max_ret + 6 - 1 do
        local v118 = U.Notes[(i - 1) % 6 + 1];
        local v119 = u10.First + (i - 1) * TimingFit.Beat - v113;
        local v120 = TimingFit.CountIn < i;
        v118.Position = UDim2.new(0.5, 0, 0, u10.HitY - math.min(v119, math_clamp_ret * 1.5) * v116);
        local v121;

        if v120 then
            v121 = Color.BrassBright;
        else
            v121 = Color.CreamDim;
        end;

        v118.BackgroundColor3 = v121;
        v118.BackgroundTransparency = u10.HitOf[i - TimingFit.CountIn] and 1 or (v120 and 0 or 0.45) + (v119 >= 0 and 0 or math.min(0.5, -v119 * 4));
        local _ = i;
    end;
end;

local function robot(p122) -- Line: 589
    -- upvalues: u10 (ref), TimingFit (copy), tap (copy)
    local Robot = u10.Robot;

    while true do
        local v123 = u10.First + (Robot.K - 1) * TimingFit.Beat;
        local v124;

        if u10.Stage == "Watch" then
            v124 = true;
        elseif u10.Stage == "Check" then
            v124 = Robot.Follow == "Eye";
        else
            v124 = false;
        end;

        local v125;

        if v124 then
            v125 = Robot.Eye - (u10.Stage ~= "Check" and 0 or u10.Visual / 1000);
        else
            v125 = Robot.Ear;
        end;

        local v126 = Robot.Hand + v125;
        local Bell = Robot.Bell;

        if not Bell then
            local v127 = Robot.Rng:NextNumber();
            local math_max_ret = math.max(v127, 1e-9);
            local v128 = math.log(math_max_ret) * -2;
            local math_sqrt_ret = math.sqrt(v128);
            local v129 = 6.283185307179586 * Robot.Rng:NextNumber();
            Bell = math_sqrt_ret * math.cos(v129);
        end;

        Robot.Bell = Bell;
        local v130 = v123 + v126 + Robot.Sd * Robot.Bell;

        if p122 < v130 then
            return;
        end;

        Robot.Bell = nil;
        Robot.K = Robot.K + 1;
        tap(v130);

        if not u10 or Robot.Stage ~= u10.Stage then
            return;
        end;
    end;
end;

function u1.Step() -- Line: 609
    -- upvalues: u10 (ref), Clock (copy), AudioEngine (copy), u5 (copy), begin (copy), fail (copy), u2 (copy), u4 (copy), groove (copy), drawNotes (copy), Color (copy), robot (copy), TimingFit (copy), finish (copy)
    if not u10 then
        return;
    end;

    local v131 = Clock.ServerNow();
    local U = u10.U;

    if u10.Stage == "Loading" then
        if AudioEngine.Ready and (Clock.HasMixer() and AudioEngine.FilesIn(AudioEngine.HitFiles(u5))) then
            begin("Listen");

            return;
        end;

        if os.clock() - u10.LoadAt > 12 then
            u10.Stage = "Listen";
            fail("Sound");
        end;

        return;
    end;

    if not u2[u10.Stage] then
        return;
    end;

    if u4[u10.Stage] then
        groove();
    end;

    if u10.Stage ~= "Listen" then
        drawNotes(v131);
    end;

    local math_clamp_ret = math.clamp(v131 - (u10.At or v131), 0, 0.1);
    u10.At = v131;
    u10.Shown = math.min(u10.Filled, u10.Shown + u10.Rate * math_clamp_ret);
    U.Fill.Size = UDim2.fromScale(u10.Shown, 1);
    local v132 = (os.clock() - (u10.PulseAt or -1)) / 0.18;
    local math_clamp_ret2 = math.clamp(v132, 0, 1);

    if u10.Stage == "Listen" then
        U.Pad.BackgroundColor3 = Color.Brass:Lerp(Color.CharcoalLift, math_clamp_ret2);
    else
        U.TrackEdge.Transparency = math_clamp_ret2 * 0.3;
        U.TrackEdge.Color = Color.Cream:Lerp(Color.Brass, math_clamp_ret2);
    end;

    if u10.Robot then
        if u10.Robot.Stage ~= u10.Stage or u10.Robot.First ~= u10.First then
            local Robot = u10.Robot;
            local Robot2 = u10.Robot;
            local First = u10.First;
            u10.Robot.Stage = u10.Stage;
            Robot.First = First;
            Robot2.K = 1;
        end;

        robot(v131);

        if not (u10 and u2[u10.Stage]) then
            return;
        end;
    end;

    local v133 = TimingFit.Closed(v131 - (u10.Stage ~= "Check" and 0 or u10.Judge / 1000), u10.First) - TimingFit.CountIn;

    if u10.Beats < v133 and v133 >= 1 then
        u10.Beats = v133;

        if u10.DeadN >= 6 then
            fail("Sound");

            return;
        end;

        local v134 = v133 - u10.DeadN;
        local v135 = TimingFit.Fit(u10.Taps);
        local v136 = TimingFit.Next(v135, v134);
        u10.Filled = math.max(u10.Filled, TimingFit.Progress(v135, v134));
        u10.Rate = (u10.Filled - u10.Shown) / TimingFit.Beat;

        if U.Note.Text ~= "Keep going..." then
            U.Note.Text = "Keep going...";
        end;

        if v136 == "Done" then
            finish(v135);

            return;
        end;

        if v136 ~= "Go" then
            fail(v136);
        end;
    end;
end;

function u1.IsOpen() -- Line: 681
    -- upvalues: u10 (ref)
    return u10 ~= nil;
end;

function u1.Close() -- Line: 686
    -- upvalues: u10 (ref), ContextActionService (copy), Input (copy), AudioEngine (copy)
    local v137 = u10;

    if not v137 then
        return false;
    end;

    u10 = nil;
    v137.U.Gui:Destroy();

    for _, v in v137.Conns do
        v:Disconnect();
    end;

    ContextActionService:UnbindAction("JBS_TimingTestKeys");
    Input.SetMode(nil);
    Input.SetContext("Calibration", false);
    Input.HideTouchControls("Calibration", false);
    AudioEngine.SetTestQuiet(false);

    if v137.OnClose then
        v137.OnClose();
    end;

    return true;
end;

local function done(p138) -- Line: 707
    -- upvalues: u10 (ref), u1 (copy)
    local v139 = u10 and u10.OnDone;
    u1.Close();

    if v139 then
        task.spawn(v139, p138);
    end;
end;

local u144 = {
    Go = function() -- Line: 716, Name: Go
        -- upvalues: u10 (ref), page (copy), begin (copy), Settings (copy), HitTiming (copy), u1 (copy)
        if u10.Stage == "Intro" then
            u10.LoadAt = os.clock();
            page("Loading", "Getting the drums ready", "One moment.", "", {
                Cancel = "Cancel"
            });

            return;
        end;

        if u10.Stage ~= "Problem" then
            if u10.Stage == "Result" then
                local v140 = {
                    Device = u10.Dev,
                    Judge = u10.Judge,
                    Visual = u10.Visual
                };
                Settings.SetTimingFor(v140.Device, v140.Judge, v140.Visual);
                Settings.Flush();
                HitTiming.Clear(v140.Device);
                local v141 = u10 and u10.OnDone;
                u1.Close();

                if v141 then
                    task.spawn(v141, v140);
                end;
            end;

            return;
        end;

        local FailedStep = u10.FailedStep;
        local v142;

        if FailedStep == "Listen" or FailedStep == "Check" and (u10.Failed == "OffBeat" or u10.Failed == "Unsure") then
            v142 = true;
        elseif u10.Failed == "Few" then
            v142 = u10.OtherDev;
        else
            v142 = false;
        end;

        if not v142 then
            begin(FailedStep);

            return;
        end;

        u10.Dev = nil;
        u10.Fits = {};
        u10.FirstOff = nil;

        if u10.Deaf then
            begin("Watch");

            return;
        end;

        u10.LoadAt = os.clock();
        page("Loading", "Getting the drums ready", "One moment.", "", {
            Cancel = "Cancel"
        });
    end,

    Second = function() -- Line: 744, Name: Second
        -- upvalues: u10 (ref), begin (copy)
        if u10.Stage ~= "Result" then
            u10.Fits.Listen = nil;
            u10.Deaf = true;
            begin("Watch");

            return;
        end;

        u10.Dev = nil;
        u10.Fits = {};
        u10.FirstOff = nil;
        u10.Deaf = false;
        begin("Listen");
    end,

    Cancel = function() -- Line: 753, Name: Cancel
        -- upvalues: u10 (ref), u1 (copy)
        local v143 = u10 and u10.OnDone;
        u1.Close();

        if v143 then
            task.spawn(v143, nil);
        end;
    end
};
local u145 = {
    Enum.KeyCode.Space,
    Enum.KeyCode.Return,
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.ButtonY,
    Enum.KeyCode.ButtonB
};

local function buildScreen(p146) -- Line: 148
    -- upvalues: Players (copy), Color (copy), UITheme (copy), Shared (copy), Settings (copy), button (copy)
    local v147 = {
        Notes = {},
        Ticks = {},
        Chips = {}
    };
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "JBS_Calibration";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 90;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
    v147.Gui = ScreenGui;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Shade";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.Modal = true;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.BackgroundColor3 = Color.Black;
    TextButton.BackgroundTransparency = 0.12;
    TextButton.BorderSizePixel = 0;
    TextButton.Parent = ScreenGui;
    v147.Bg = TextButton;
    local Charcoal = Color.Charcoal;
    local Large = UITheme.Radius.Large;
    local Frame = Instance.new("Frame");
    Frame.Name = "Card";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Charcoal;
    Frame.ZIndex = 2;
    Frame.Parent = TextButton;

    if Large then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = Large;
        UICorner.Parent = Frame;
    end;

    local Brass = Color.Brass;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Brass;
    UIStroke.Thickness = 2;
    UIStroke.Transparency = 0.15;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = Frame;
    v147.Card = Frame;
    v147.Scale = Instance.new("UIScale");
    v147.Scale.Parent = Frame;
    local Display = UITheme.Font.Display;
    local Brass2 = Color.Brass;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Display;
    TextLabel.TextSize = 20;
    TextLabel.TextColor3 = Brass2;
    TextLabel.TextWrapped = true;
    TextLabel.Text = "";
    TextLabel.ZIndex = 3;
    TextLabel.Parent = Frame;
    v147.Title = TextLabel;
    v147.Title.Text = "SET YOUR TIMING";

    for i, v in { "1  LISTEN", "2  WATCH", "3  PLAY" } do
        local CharcoalLift = Color.CharcoalLift;
        local Pill = UITheme.Radius.Pill;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Step" .. i;
        Frame2.BorderSizePixel = 0;
        Frame2.BackgroundColor3 = CharcoalLift;
        Frame2.ZIndex = 3;
        Frame2.Parent = Frame;

        if Pill then
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = Pill;
            UICorner.Parent = Frame2;
        end;

        local BodyBold = UITheme.Font.BodyBold;
        local CreamDim = Color.CreamDim;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Label";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = BodyBold;
        TextLabel2.TextSize = 15;
        TextLabel2.TextColor3 = CreamDim;
        TextLabel2.TextWrapped = true;
        TextLabel2.Text = "";
        TextLabel2.ZIndex = 4;
        TextLabel2.Parent = Frame2;
        TextLabel2.Size = UDim2.fromScale(1, 1);
        TextLabel2.Text = v;
        TextLabel2.TextWrapped = false;
        v147.Chips[i] = {
            Frame = Frame2,
            Label = TextLabel2
        };
    end;

    local Display2 = UITheme.Font.Display;
    local BrassBright = Color.BrassBright;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Heading";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = Display2;
    TextLabel2.TextSize = 34;
    TextLabel2.TextColor3 = BrassBright;
    TextLabel2.TextWrapped = true;
    TextLabel2.Text = "";
    TextLabel2.ZIndex = 3;
    TextLabel2.Parent = Frame;
    v147.Big = TextLabel2;
    local BodyMedium = UITheme.Font.BodyMedium;
    local Cream = Color.Cream;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Body";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = BodyMedium;
    TextLabel3.TextSize = 19;
    TextLabel3.TextColor3 = Cream;
    TextLabel3.TextWrapped = true;
    TextLabel3.Text = "";
    TextLabel3.ZIndex = 3;
    TextLabel3.Parent = Frame;
    v147.Body = TextLabel3;
    v147.Body.TextYAlignment = Enum.TextYAlignment.Top;
    local BodyMedium2 = UITheme.Font.BodyMedium;
    local CreamDim = Color.CreamDim;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Note";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = BodyMedium2;
    TextLabel4.TextSize = 16;
    TextLabel4.TextColor3 = CreamDim;
    TextLabel4.TextWrapped = true;
    TextLabel4.Text = "";
    TextLabel4.ZIndex = 3;
    TextLabel4.Parent = Frame;
    v147.Note = TextLabel4;
    local CharcoalLift = Color.CharcoalLift;
    local Pill = UITheme.Radius.Pill;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Progress";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = CharcoalLift;
    Frame2.ZIndex = 3;
    Frame2.Parent = Frame;

    if Pill then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = Pill;
        UICorner.Parent = Frame2;
    end;

    v147.Progress = Frame2;
    local Progress = v147.Progress;
    local Brass3 = Color.Brass;
    local Pill2 = UITheme.Radius.Pill;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Fill";
    Frame3.BorderSizePixel = 0;
    Frame3.BackgroundColor3 = Brass3;
    Frame3.ZIndex = 4;
    Frame3.Parent = Progress;

    if Pill2 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = Pill2;
        UICorner.Parent = Frame3;
    end;

    v147.Fill = Frame3;
    v147.Fill.Size = UDim2.fromScale(0, 1);
    local Black = Color.Black;
    local Small = UITheme.Radius.Small;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Bar";
    Frame4.BorderSizePixel = 0;
    Frame4.BackgroundColor3 = Black;
    Frame4.ZIndex = 3;
    Frame4.Parent = Frame;

    if Small then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = Small;
        UICorner.Parent = Frame4;
    end;

    v147.Bar = Frame4;
    local Bar = v147.Bar;
    local EmeraldBright = Color.EmeraldBright;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Good";
    Frame5.BorderSizePixel = 0;
    Frame5.BackgroundColor3 = EmeraldBright;
    Frame5.ZIndex = 4;
    Frame5.Parent = Bar;
    Frame5.AnchorPoint = Vector2.new(0.5, 0);
    Frame5.Position = UDim2.fromScale(0.5, 0);
    Frame5.Size = UDim2.fromScale(require(Shared.Config).Judgements[1].Window / 1000 / 0.15, 1);
    Frame5.BackgroundTransparency = 0.45;
    local Bar2 = v147.Bar;
    local BrassBright2 = Color.BrassBright;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Middle";
    Frame6.BorderSizePixel = 0;
    Frame6.BackgroundColor3 = BrassBright2;
    Frame6.ZIndex = 5;
    Frame6.Parent = Bar2;
    Frame6.AnchorPoint = Vector2.new(0.5, 0);
    Frame6.Position = UDim2.fromScale(0.5, 0);
    Frame6.Size = UDim2.new(0, 2, 1, 0);

    for _, v in {
        { "EARLY", 0, Enum.TextXAlignment.Left },
        { "LATE", 1, Enum.TextXAlignment.Right }
    } do
        local Bar3 = v147.Bar;
        local v148 = v[1];
        local BodyBold = UITheme.Font.BodyBold;
        local CreamDim2 = Color.CreamDim;
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = v148;
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = BodyBold;
        TextLabel5.TextSize = 15;
        TextLabel5.TextColor3 = CreamDim2;
        TextLabel5.TextWrapped = true;
        TextLabel5.Text = "";
        TextLabel5.ZIndex = 5;
        TextLabel5.Parent = Bar3;
        TextLabel5.AnchorPoint = Vector2.new(v[2], 0);
        TextLabel5.Position = UDim2.new(v[2], v[2] == 0 and 10 or -10, 0, 0);
        TextLabel5.Size = UDim2.new(0.3, 0, 1, 0);
        TextLabel5.TextXAlignment = v[3];
        TextLabel5.Text = v[1];
    end;

    for i = 1, 28 do
        local Bar3 = v147.Bar;
        local Cream2 = Color.Cream;
        local UDim_new_ret = UDim.new(1, 0);
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Tick";
        Frame7.BorderSizePixel = 0;
        Frame7.BackgroundColor3 = Cream2;
        Frame7.ZIndex = 6;
        Frame7.Parent = Bar3;

        if UDim_new_ret then
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim_new_ret;
            UICorner.Parent = Frame7;
        end;

        Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame7.Size = UDim2.new(0, 4, 0.72, 0);
        Frame7.BackgroundTransparency = 1;
        v147.Ticks[i] = Frame7;
        local _ = i;
    end;

    local Black2 = Color.Black;
    local Medium = UITheme.Radius.Medium;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Lanes";
    Frame7.BorderSizePixel = 0;
    Frame7.BackgroundColor3 = Black2;
    Frame7.ZIndex = 3;
    Frame7.Parent = Frame;

    if Medium then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = Medium;
        UICorner.Parent = Frame7;
    end;

    Frame7.ClipsDescendants = true;
    Frame7.BackgroundTransparency = 0.1;
    local Brass4 = Color.Brass;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Brass4;
    UIStroke2.Thickness = 2;
    UIStroke2.Transparency = 0.3;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = Frame7;
    v147.Track = Frame7;
    v147.TrackEdge = UIStroke2;
    local v149 = UITheme.LaneColors(Settings.Get().ColorBlind);

    for i = 1, 4 do
        local v150 = v149[i];
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Lane" .. i;
        Frame8.BorderSizePixel = 0;
        Frame8.BackgroundColor3 = v150;
        Frame8.ZIndex = 3;
        Frame8.Parent = Frame7;
        Frame8.BackgroundTransparency = 0.9;
        Frame8.Position = UDim2.fromScale((i - 1) / 4, 0);
        Frame8.Size = UDim2.fromScale(0.25, 1);
        local _ = i;
    end;

    for i = 1, 6 do
        local BrassBright3 = Color.BrassBright;
        local UDim_new_ret = UDim.new(1, 0);
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Note";
        Frame8.BorderSizePixel = 0;
        Frame8.BackgroundColor3 = BrassBright3;
        Frame8.ZIndex = 5;
        Frame8.Parent = Frame7;

        if UDim_new_ret then
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim_new_ret;
            UICorner.Parent = Frame8;
        end;

        Frame8.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame8.Size = UDim2.new(0.86, 0, 0, 18);
        Frame8.BackgroundTransparency = 1;
        v147.Notes[i] = Frame8;
        local _ = i;
    end;

    local Cream2 = Color.Cream;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "HitLine";
    Frame8.BorderSizePixel = 0;
    Frame8.BackgroundColor3 = Cream2;
    Frame8.ZIndex = 4;
    Frame8.Parent = Frame7;
    v147.Hit = Frame8;
    v147.Hit.AnchorPoint = Vector2.new(0, 0.5);
    v147.Hit.Size = UDim2.new(1, 0, 0, 4);
    local BodyBold = UITheme.Font.BodyBold;
    local Cream3 = Color.Cream;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Word";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = BodyBold;
    TextLabel5.TextSize = 18;
    TextLabel5.TextColor3 = Cream3;
    TextLabel5.TextWrapped = true;
    TextLabel5.Text = "";
    TextLabel5.ZIndex = 6;
    TextLabel5.Parent = Frame7;
    v147.Word = TextLabel5;
    v147.Word.AnchorPoint = Vector2.new(0.5, 0);
    v147.Word.Size = UDim2.new(1, 0, 0, 24);
    local CharcoalLift2 = Color.CharcoalLift;
    local UDim_new_ret = UDim.new(1, 0);
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "Pad";
    Frame9.BorderSizePixel = 0;
    Frame9.BackgroundColor3 = CharcoalLift2;
    Frame9.ZIndex = 3;
    Frame9.Parent = Frame;

    if UDim_new_ret then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim_new_ret;
        UICorner.Parent = Frame9;
    end;

    v147.Pad = Frame9;
    local Pad = v147.Pad;
    local Brass5 = Color.Brass;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.Color = Brass5;
    UIStroke3.Thickness = 4;
    UIStroke3.Transparency = 0;
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke3.Parent = Pad;
    v147.PadEdge = UIStroke3;
    local Pad2 = v147.Pad;
    local Display3 = UITheme.Font.Display;
    local Cream4 = Color.Cream;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "Label";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = Display3;
    TextLabel6.TextSize = 26;
    TextLabel6.TextColor3 = Cream4;
    TextLabel6.TextWrapped = true;
    TextLabel6.Text = "";
    TextLabel6.ZIndex = 4;
    TextLabel6.Parent = Pad2;
    v147.PadWord = TextLabel6;
    v147.PadWord.Size = UDim2.fromScale(1, 1);
    v147.PadWord.Text = "TAP";
    v147.Go = button(Frame, "Go", "Start", Color.EmeraldBright, p146.Go);
    v147.Second = button(Frame, "Second", "Try again", Color.CharcoalLift, p146.Second);
    v147.Cancel = button(Frame, "Cancel", "Cancel", Color.Burgundy, p146.Cancel);

    return v147;
end;

for i = 65, 90 do
    local v151 = Enum.KeyCode[string.char(i)];
    table.insert(u145, v151);
    local _ = i;
end;

local function onKey(p152, p153, p154) -- Line: 763
    -- upvalues: u10 (ref), UserInputService (copy), u2 (copy), Input (copy), u144 (copy), tap (copy)
    if not u10 or UserInputService:GetFocusedTextBox() then
        return Enum.ContextActionResult.Pass;
    end;

    if u2[u10.Stage] then
        if p153 == Enum.UserInputState.Begin then
            if p154.KeyCode == Enum.KeyCode.ButtonB and not Input.IsLaneKey(p154.KeyCode) then
                u144.Cancel();
            else
                tap(Input.PressTime());
            end;
        end;

        return Enum.ContextActionResult.Sink;
    end;

    if u10.HoldTo and os.clock() < u10.HoldTo then
        return Enum.ContextActionResult.Sink;
    end;

    return Enum.ContextActionResult.Pass;
end;

function u1.Open(p155) -- Line: 780
    -- upvalues: u10 (ref), buildScreen (copy), u144 (copy), AudioEngine (copy), Input (copy), tap (copy), place (copy), GuiService (copy), ContextActionService (copy), onKey (copy), u145 (copy), Settings (copy), page (copy), u1 (copy)
    if u10 then
        return false, "The timing test is open already.";
    end;

    local v156 = p155 or {};
    u10 = {
        Stage = "Intro",
        DeadN = 0,
        Beats = 0,
        Filled = 0,
        Shown = 0,
        Rate = 0,
        Judge = 0,
        Visual = 0,
        LastTap = (-1 / 0),
        Taps = {},
        Fits = {},
        Dead = {},
        HitOf = {},
        Conns = {},
        OnDone = v156.OnDone,
        OnClose = v156.OnClose,
        Robot = v156.Robot,
        U = buildScreen(u144)
    };
    AudioEngine.SetTestQuiet(true, 0.7);
    Input.SetContext("Calibration", true);
    Input.HideTouchControls("Calibration", true);
    table.insert(u10.Conns, Input.Pressed:Connect(function(p157, p158, p159) -- Line: 791
        -- upvalues: tap (ref)
        tap(p159);
    end));
    table.insert(u10.Conns, u10.U.Bg.InputBegan:Connect(function(p160) -- Line: 794
        -- upvalues: tap (ref), Input (ref)
        local UserInputType = p160.UserInputType;

        if (UserInputType == Enum.UserInputType.Touch or UserInputType == Enum.UserInputType.MouseButton1) and p160.UserInputState == Enum.UserInputState.Begin then
            tap(Input.PressTime());
        end;
    end));
    local Conns = u10.Conns;
    local PropertyChangedSignal = u10.U.Gui:GetPropertyChangedSignal("AbsoluteSize");
    table.insert(Conns, PropertyChangedSignal:Connect(function() -- Line: 800
        -- upvalues: u10 (ref), place (ref)
        if u10 then
            place();
        end;
    end));
    local Conns2 = u10.Conns;
    local PropertyChangedSignal2 = GuiService:GetPropertyChangedSignal("TopbarInset");
    table.insert(Conns2, PropertyChangedSignal2:Connect(function() -- Line: 805
        -- upvalues: u10 (ref), place (ref)
        if u10 then
            place();
        end;
    end));
    ContextActionService:BindActionAtPriority("JBS_TimingTestKeys", onKey, false, Enum.ContextActionPriority.High.Value + 60, table.unpack(u145));
    local v161 = Settings.DeviceKey(Input.DeviceKind()) or "KeyboardMouse";
    local v162;

    if (Settings.Get().Volumes.Master or 1) < 0.15 then
        v162 = "Your Master volume is nearly off. Turn it up first.";
    else
        local string_format = string.format;
        local v163 = u1.DeviceNames[v161];
        local v164;

        if Settings.JudgeOffsetFor(v161) == 0 then
            v164 = "not set yet";
        else
            local v165 = Settings.JudgeOffsetFor(v161);
            v164 = v165 == 0 and "0 ms" or string.format("%+d ms", v165);
        end;

        v162 = string_format("%s now: %s", v163, v164);
    end;

    page("Intro", "Line up your hits", "Sound and picture reach every device a little late. This takes about a minute and fits the game to yours.\nUse the speaker or headphones you play with.", v162, {
        Go = "Start",
        Cancel = "Cancel"
    });

    return true;
end;

function u1.Dev(p166, p167) -- Line: 822
    -- upvalues: RunService (copy), u10 (ref), u144 (copy), tap (copy), Input (copy)
    if not RunService:IsStudio() then
        return nil;
    end;

    if p166 == "robot" and u10 then
        u10.Robot = type(p167) == "table" and {
            K = 1,
            Ear = p167.Ear or 0,
            Eye = p167.Eye or 0,
            Hand = p167.Hand or 0,
            Sd = p167.Sd or 0.015,
            Follow = p167.Follow or "Ear",
            Rng = Random.new(p167.Seed or 1)
        } or nil;
    elseif p166 == "press" and (u10 and u144[p167]) then
        u144[p167]();
    elseif p166 == "tap" then
        tap(Input.PressTime());
    end;

    if not u10 then
        return {
            Open = false
        };
    end;

    local v168 = {
        Open = true,
        Stage = u10.Stage,
        Round = u10.FirstOff and 2 or 1,
        Held = u10.HoldTo ~= nil,
        Beats = u10.Beats,
        Taps = #u10.Taps,
        Dead = u10.DeadN,
        Judge = u10.Judge,
        Visual = u10.Visual,
        Dev = u10.Dev,
        Failed = u10.Failed,
        Off = u10.Off,
        First = u10.First,
        Heading = u10.U.Big.Text,
        Body = u10.U.Body.Text,
        Note = u10.U.Note.Text,
        Fits = {}
    };

    for i, v in u10.Fits do
        v168.Fits[i] = {
            Ms = math.floor(v.Center * 1000 + 0.5),
            Scatter = math.floor(v.Scatter * 1000 + 0.5),
            N = v.N,
            Sure = math.floor(v.Error * 1000 + 0.5)
        };
    end;

    return v168;
end;

return u1;