-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local Timing = require(Shared.Timing);
local WordArt = require(Shared:WaitForChild("WordArt"));
local SoloTurn = require(Shared:WaitForChild("SoloTurn"));
local Kit = require(script.Parent:WaitForChild("Kit"));
local Device = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Device"));
local Detail = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Detail"));
local u1 = {
    Id = "Virtuoso"
};
local NumberSequence_new_ret = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.3, 0.4),
    NumberSequenceKeypoint.new(0.6, 0.1),
    NumberSequenceKeypoint.new(1, 0.05)
});
local u2 = {
    Font = Font.new("rbxasset://fonts/families/Merriweather.json", Enum.FontWeight.Heavy, Enum.FontStyle.Italic),
    FontSmall = Font.new("rbxasset://fonts/families/Merriweather.json", Enum.FontWeight.Bold, Enum.FontStyle.Italic),
    Fill = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 250, 214)),
        ColorSequenceKeypoint.new(0.35, Color3.fromRGB(255, 214, 92)),
        ColorSequenceKeypoint.new(0.6, Color3.fromRGB(236, 164, 34)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 92, 14))
    }),
    RayColor = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 214, 92)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 240, 170)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)) }),
    Dust = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 236, 150), Color3.fromRGB(255, 200, 70) },
    Glow = Color3.fromRGB(255, 196, 40),
    GlowStroke = Color3.fromRGB(255, 170, 20),
    Rim = Color3.fromRGB(84, 50, 6),
    RimStroke = Color3.fromRGB(128, 80, 12),
    Edge = Color3.fromRGB(255, 252, 236),
    Heat = Color3.fromRGB(255, 255, 255)
};
u1.GoldId = "Legend";
local u3 = nil;

local function lookKey(p4) -- Line: 83
    -- upvalues: u3 (ref), Config (copy), u1 (copy)
    if u3 == nil then
        u3 = false;

        for _, v in Config.Difficulties do
            if v.Id == u1.GoldId then
                u3 = string.upper(v.Name);
            end;
        end;
    end;

    return u3 and (type(p4) == "string" and string.upper(p4) == u3) and "Gold" or "Art";
end;

u1.LookOf = lookKey;
local u5 = {
    Flames = 8,
    Embers = 4,
    Ignite = 6
};
local u6 = {
    Hero = {
        Glow = true,
        Pulse = true,
        Heats = 2,
        Flames = 16,
        Embers = 8,
        Ignite = 10,
        Step = 0
    },
    Inline = {
        Glow = true,
        Heats = 2,
        Flames = 0,
        Embers = 2,
        Ignite = 0,
        Step = 0.016666666666666666
    },
    Button = {
        Glow = true,
        Outline = true,
        Heats = 2,
        Flames = 0,
        Embers = 0,
        Ignite = 0,
        Step = 0.03333333333333333,
        Low = true
    },
    Row = {
        Heats = 1,
        Flames = 0,
        Embers = 0,
        Ignite = 0,
        Step = 0.041666666666666664,
        Low = true,
        Capped = true
    }
};
u1.Tiers = u6;

function u1.Escape(p7) -- Line: 115
    return string.gsub(string.gsub(string.gsub(p7, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
end;

function u1.Hide(p8, p9) -- Line: 122
    return (not p9 and "<stroke transparency=\"1\"><font transparency=\"1\">" or string.format("<stroke transparency=\"1\"><font transparency=\"1\" size=\"%d\">", p9)) .. p8 .. "</font></stroke>";
end;

local function plainOf(p10) -- Line: 127
    local string_gsub_ret = string.gsub(p10, "<[^>]+>", "");
    local string_gsub_ret2 = string.gsub(string_gsub_ret, "&lt;", "<");
    local string_gsub_ret3 = string.gsub(string_gsub_ret2, "&gt;", ">");
    local string_gsub_ret4 = string.gsub(string_gsub_ret3, "&quot;", "\"");
    local string_gsub_ret5 = string.gsub(string_gsub_ret4, "&apos;", "\'");

    return string.gsub(string_gsub_ret5, "&amp;", "&");
end;

u1.Plain = plainOf;

local function idOf(p11) -- Line: 138
    -- upvalues: Config (copy), Timing (copy)
    if type(p11) ~= "number" then
        return Timing.CurrentDifficultyId(p11);
    end;

    local v12;

    if p11 == math.floor(p11) then
        v12 = Config.Difficulties[p11];
    else
        v12 = nil;
    end;

    if v12 then
        return v12.Id;
    end;

    return nil;
end;

function u1.Burns(p13) -- Line: 147
    -- upvalues: Config (copy), Timing (copy), u1 (copy)
    local v14;

    if type(p13) == "number" then
        local v15;

        if p13 == math.floor(p13) then
            v15 = Config.Difficulties[p13];
        else
            v15 = nil;
        end;

        if v15 then
            v14 = v15.Id;
        else
            v14 = nil;
        end;
    else
        v14 = Timing.CurrentDifficultyId(p13);
    end;

    return v14 == u1.Id and true or v14 == u1.GoldId;
end;

function u1.Color(p16) -- Line: 154
    -- upvalues: SoloTurn (copy), Config (copy), Timing (copy)
    if p16 == SoloTurn.Improvised.Id then
        return SoloTurn.Improvised.Color;
    end;

    local v17;

    if type(p16) == "number" then
        local v18;

        if p16 == math.floor(p16) then
            v18 = Config.Difficulties[p16];
        else
            v18 = nil;
        end;

        if v18 then
            v17 = v18.Id;
        else
            v17 = nil;
        end;
    else
        v17 = Timing.CurrentDifficultyId(p16);
    end;

    for _, v in Config.Difficulties do
        if v.Id == v17 and typeof(v.Color) == "Color3" then
            return v.Color:Lerp(Color3.new(1, 1, 1), 0.3);
        end;
    end;

    return nil;
end;

local function colored(p19) -- Line: 167
    -- upvalues: u1 (copy), lookKey (copy)
    local Color = u1.Color;
    local v20;

    if lookKey(p19) == "Gold" then
        v20 = u1.GoldId;
    else
        v20 = u1.Id;
    end;

    local v21 = Color(v20) or Color3.new(1, 1, 1);

    return string.format("<font color=\"#%s\">%s</font>", v21:ToHex(), (string.gsub(string.gsub(string.gsub(p19, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")));
end;

function u1.Text(p22) -- Line: 175
    -- upvalues: lookKey (copy), u1 (copy)
    if type(p22) == "string" and (lookKey(p22) == "Art" and string.upper(p22) == string.upper(u1.Id)) then
        return string.upper(p22);
    end;

    return p22;
end;

function u1.RowGap(p23) -- Line: 180
    -- upvalues: lookKey (copy), WordArt (copy)
    return lookKey(p23) ~= "Art" and 1 or WordArt.RowGap;
end;

local u24 = false;
local u25 = false;

function u1.Ready(p26) -- Line: 187
    -- upvalues: lookKey (copy), u24 (ref)
    return lookKey(p26) == "Gold" and true or u24;
end;

function u1.Ratio(p27) -- Line: 192
    -- upvalues: lookKey (copy), WordArt (copy), Kit (copy), u2 (copy)
    if lookKey(p27) == "Art" then
        return WordArt.Letters;
    end;

    local v28 = 100 / math.max(1, Kit.Scale or 1);
    local math_floor_ret = math.floor(v28);
    local v29 = Kit.measure(p27, u2.Font, math_floor_ret).X / math_floor_ret;

    return math.max(0.01, v29);
end;

function u1.Least() -- Line: 202
    -- upvalues: Kit (copy)
    local v30 = Kit.MinText or 0;
    local v31 = 13 / math.max(Kit.Scale or 1, 0.01);
    local math_ceil_ret = math.ceil(v31);

    return math.max(v30, math_ceil_ret);
end;

function u1.Fit(p32, p33, p34, p35, p36, p37, p38) -- Line: 221
    -- upvalues: u1 (copy), lookKey (copy), WordArt (copy), Kit (copy)
    local v39 = u1.Ratio(p35);

    if lookKey(p35) == "Art" then
        if p37 then
            p37 = p37.Family;
        end;

        if p38 then
            p32 = nil;
        end;

        return WordArt.Size(p37, p33, p32, p34, Kit.Scale or 1, p38 and "Alone" or p36), v39;
    end;

    local math_floor_ret = math.floor(p33 * 1.45);
    local math_min_ret = math.min(100, math_floor_ret);
    local math_floor_ret2 = math.floor(p32 * 0.94 / v39);
    local math_ceil_ret = math.ceil(p33 * 0.7);
    local math_min_ret2 = math.min(math_ceil_ret, math_min_ret);
    local math_clamp_ret = math.clamp(math_floor_ret2, math_min_ret2, math_min_ret);
    local v40 = u1.Least();
    local math_max_ret = math.max(math_clamp_ret, v40);

    if p34 then
        local math_floor_ret3 = math.floor((p34.X - 2) / (v39 + (p36 == "Row" and 0.05 or 0.1) * 2));
        local math_floor_ret4 = math.floor(p34.Y / 1.25);
        math_max_ret = math.min(math_max_ret, math_floor_ret3, math_floor_ret4);
    end;

    local math_min_ret3 = math.min(math_max_ret, 100);

    if math_min_ret3 < v40 then
        return nil, v39;
    end;

    return math_min_ret3, v39;
end;

function u1.Place(u41, u42, p43, p44, p45) -- Line: 244
    -- upvalues: lookKey (copy), WordArt (copy), Kit (copy)
    local v46;

    if lookKey(u41) == "Art" then
        v46 = WordArt.Under(p43, p44, function(p47) -- Line: 247
            -- upvalues: Kit (ref), u41 (copy), u42 (copy)
            return Kit.measure(u41, u42, p47).X;
        end);
    else
        v46 = p43;
    end;

    if p43 <= v46 then
        return nil, p45;
    end;

    return v46, Kit.measure(u41, u42, v46).X;
end;

function u1.Drop(p48, p49, p50, p51, p52) -- Line: 259
    -- upvalues: lookKey (copy), WordArt (copy)
    if lookKey(p48) ~= "Art" then
        return 0;
    end;

    if p49 then
        p49 = p49.Family;
    end;

    return WordArt.Drop(p49, p50, p51, p52);
end;

local function settings() -- Line: 263
    -- upvalues: Kit (copy)
    local Ctx = Kit.Ctx;
    local success, result = pcall(function() -- Line: 265
        -- upvalues: Ctx (copy)
        local v53 = Ctx and Ctx.Settings and Ctx.Settings.Get();

        return v53;
    end);

    return (not success or type(result) ~= "table") and {} or result;
end;

local function effectsLevel(p54) -- Line: 273
    -- upvalues: Detail (copy)
    local AudienceEffects = p54.AudienceEffects;
    local v55 = AudienceEffects ~= "Reduced" and AudienceEffects ~= "Off" and "Full" or AudienceEffects;

    return v55 == "Full" and (p54.ReducedParticles == true or Detail.Low()) and "Reduced" or v55;
end;

function u1.EffectsLevel() -- Line: 283
    -- upvalues: settings (copy), Detail (copy)
    local v56 = settings();
    local AudienceEffects = v56.AudienceEffects;
    local v57 = AudienceEffects ~= "Reduced" and AudienceEffects ~= "Off" and "Full" or AudienceEffects;

    return v57 == "Full" and (v56.ReducedParticles == true or Detail.Low()) and "Reduced" or v57;
end;

local function ratesFor(p58) -- Line: 290
    -- upvalues: Kit (copy), UserInputService (copy), Device (copy), Detail (copy), u5 (copy), settings (copy)
    local v59 = {
        Flames = p58.Flames or 0,
        Embers = p58.Embers or 0,
        Ignite = p58.Ignite or 0
    };
    local Ctx = Kit.Ctx;

    if Ctx then
        Ctx = Ctx.State;
    end;

    local v60 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled or Device.Console and Device.Lean;
    local v61 = Detail.Low();

    if Ctx and (Ctx.Phase and (Ctx.Phase() == "Performing" and v60)) or v61 then
        for i, v in v59 do
            v59[i] = math.min(v, u5[i]);
        end;
    end;

    local v62 = settings();
    local AudienceEffects = v62.AudienceEffects;
    local v63 = AudienceEffects ~= "Reduced" and AudienceEffects ~= "Off" and "Full" or AudienceEffects;
    local v64 = v63 == "Full" and (v62.ReducedParticles == true or Detail.Low()) and "Reduced" or v63;
    local v65 = v62.ReducedParticles == true and true or v61;

    return v64 == "Off" and {
        Flames = 0,
        Embers = 0,
        Ignite = 0
    } or ((v65 or v64 == "Reduced") and {
        Flames = v59.Flames / 2,
        Embers = v65 and 0 or v59.Embers / 2,
        Ignite = math.floor(v59.Ignite / 2)
    } or v59);
end;

local function chainScale(p66) -- Line: 313
    local v67 = 1;

    while p66 and not p66:IsA("LayerCollector") do
        local v68 = p66:FindFirstChildOfClass("UIScale");

        if v68 then
            v67 = v67 * v68.Scale;
        end;

        p66 = p66.Parent;
    end;

    return math.max(v67, 0.01);
end;

local function inView(p69) -- Line: 326
    if not p69:IsDescendantOf(game) then
        return nil;
    end;

    local X = p69.AbsolutePosition.X;
    local Y = p69.AbsolutePosition.Y;
    local v70 = X + p69.AbsoluteSize.X;
    local v71 = Y + p69.AbsoluteSize.Y;
    local v72 = p69;

    while p69 do
        if p69:IsA("LayerCollector") then
            return p69.Enabled;
        end;

        if p69:IsA("GuiObject") and not p69.Visible then
            return false;
        end;

        if p69:IsA("CanvasGroup") and p69.GroupTransparency > 0.95 then
            return false;
        end;

        if p69 ~= v72 and p69:IsA("ScrollingFrame") then
            local AbsolutePosition = p69.AbsolutePosition;
            local AbsoluteWindowSize = p69.AbsoluteWindowSize;

            if v70 < AbsolutePosition.X or (v71 < AbsolutePosition.Y or (AbsolutePosition.X + AbsoluteWindowSize.X < X or AbsolutePosition.Y + AbsoluteWindowSize.Y < Y)) then
                return false;
            end;
        end;

        p69 = p69.Parent;
    end;

    return false;
end;

local u73 = {};
local u74 = nil;
local u75 = false;
local u76 = 0;

local function look() -- Line: 362
    -- upvalues: settings (copy), Kit (copy), u73 (copy), u6 (copy), inView (copy), ratesFor (copy)
    local v77 = settings();
    local v78 = Kit.Reduced();
    local v79 = Kit.LowGraphics();
    local v80 = v77.ReducedFlashing == true and 0.3 or 1;
    local v81 = {};

    for i in u73 do
        if i.Tier ~= "Hero" then
            local v82 = u6[i.Tier];
            local v83 = inView(i.Box);
            i.Missed = v83 ~= nil and 0 or i.Missed + 1;

            if i.Missed >= 40 then
                u73[i] = nil;
                i.On = false;
            else
                i.K = i.Calm ~= nil and (i.Calm and 0.3 or 1) or v80;
                local v84;

                if v83 == true then
                    v84 = not v78;

                    if v84 then
                        local v85;

                        if v79 then
                            v85 = v82.Low;
                        else
                            v85 = v79;
                        end;

                        v84 = not v85;
                    end;
                else
                    v84 = false;
                end;

                if v84 and i.Pools then
                    i.Rates = ratesFor(i.Base);
                end;

                if v84 and v82.Capped then
                    table.insert(v81, i);
                elseif i.On ~= v84 then
                    i.On = v84;

                    if not v84 then
                        i.Rest();
                    end;
                end;
            end;
        end;
    end;

    table.sort(v81, function(p86, p87) -- Line: 394
        return p86.Seq < p87.Seq;
    end);

    for i, v in v81 do
        local v88 = i <= 8;

        if v.On ~= v88 then
            v.On = v88;

            if not v88 then
                v.Rest();
            end;
        end;
    end;
end;

local function runLoop() -- Line: 408
    -- upvalues: u74 (ref), RunService (copy), u75 (ref), look (copy), u73 (copy)
    if u74 then
        return;
    end;

    local u89 = 0;
    u74 = RunService.Heartbeat:Connect(function(p90) -- Line: 413
        -- upvalues: u89 (ref), u75 (ref), look (ref), u73 (ref), u74 (ref)
        u89 = u89 + p90;

        if u75 or u89 >= 0.5 then
            u75 = false;
            u89 = 0;
            look();

            if next(u73) == nil then
                u74:Disconnect();
                u74 = nil;

                return;
            end;
        end;

        local os_clock_ret = os.clock();

        for i in u73 do
            if i.Tier == "Hero" then
                i.Frame(os_clock_ret, p90);
            elseif i.On then
                i.Acc = i.Acc + p90;

                if i.Acc + 0.004 >= i.Step then
                    i.Frame(os_clock_ret, i.Acc);
                    i.Acc = 0;
                end;
            end;
        end;
    end);
end;

local function enlist(p91) -- Line: 439
    -- upvalues: u73 (copy), u76 (ref), u75 (ref), u74 (ref), RunService (copy), look (copy)
    if not u73[p91] then
        u76 = u76 + 1;
        p91.Seq = u76;
        p91.Missed = 0;
        p91.Acc = 0;
        p91.On = p91.Tier == "Hero";
        u73[p91] = true;
    end;

    u75 = true;

    if u74 then
        return;
    end;

    local u92 = 0;
    u74 = RunService.Heartbeat:Connect(function(p93) -- Line: 413
        -- upvalues: u92 (ref), u75 (ref), look (ref), u73 (ref), u74 (ref)
        u92 = u92 + p93;

        if u75 or u92 >= 0.5 then
            u75 = false;
            u92 = 0;
            look();

            if next(u73) == nil then
                u74:Disconnect();
                u74 = nil;

                return;
            end;
        end;

        local os_clock_ret = os.clock();

        for i in u73 do
            if i.Tier == "Hero" then
                i.Frame(os_clock_ret, p93);
            elseif i.On then
                i.Acc = i.Acc + p93;

                if i.Acc + 0.004 >= i.Step then
                    i.Frame(os_clock_ret, i.Acc);
                    i.Acc = 0;
                end;
            end;
        end;
    end);
end;

local function makeArt(p94, u95, p96) -- Line: 453
    -- upvalues: Kit (copy), u6 (copy), WordArt (copy), u25 (ref), settings (copy), Detail (copy), u73 (copy), u76 (ref), u75 (ref), u74 (ref), RunService (copy), look (copy)
    local u97 = u95.Z or (p96 == "Hero" and 30 or (not p94:IsA("GuiObject") and 1 or p94.ZIndex) + 1);
    local Frame = Kit.new("Frame", {
        Name = "Fire",
        BackgroundTransparency = 1,
        AnchorPoint = u95.Anchor or Vector2.new(0.5, 0.5),
        Position = u95.Pos or UDim2.new(),
        ZIndex = u97,
        Parent = p94
    });
    Frame:SetAttribute("ClipIntended", true);
    local v98 = u95.Rates or u6[p96];
    local u99 = {
        Dim = 0,
        Lit = false,
        Stopped = false,
        Moved = false,
        On = false,
        K = 1,
        Pools = false,
        Box = Frame,
        Tier = p96,
        Step = u6[p96].Step,
        F = u95.F,
        W = u95.W,
        Bounds = u95.Bounds,
        OnGold = u95.OnGold == true,
        T0 = os.clock(),
        Base = {
            Flames = v98.Flames or 0,
            Embers = v98.Embers or 0,
            Ignite = v98.Ignite or 0
        }
    };

    local function picture(p100, p101, p102, p103) -- Line: 463
        -- upvalues: Kit (ref), WordArt (ref), u97 (copy), Frame (copy)
        local ImageLabel = Kit.new("ImageLabel", {
            BackgroundTransparency = 1,
            ImageTransparency = 1,
            Name = p100,
            Image = WordArt.Image,
            ImageRectOffset = p101.Offset,
            ImageRectSize = p101.Size,
            AnchorPoint = p103,
            ZIndex = u97 + p102,
            Parent = Frame
        });
        ImageLabel:SetAttribute("OverlapOK", true);
        ImageLabel:SetAttribute("OffscreenOK", true);

        return ImageLabel;
    end;

    local u104 = picture("VirtuosoWord", WordArt.Word, 1, Vector2.new(0.5, 0.5));
    local u105 = picture("VirtuosoSparks", WordArt.Sparks, 2, WordArt.Foot);
    local UIScale = Kit.new("UIScale", {
        Parent = u105
    });
    u99.Part = u95.Part or Vector2.zero;
    local u106 = nil;

    local function size() -- Line: 477
        -- upvalues: WordArt (ref), u99 (copy), Frame (copy), u25 (ref), Kit (ref), u106 (ref), u104 (copy), u105 (copy), u95 (copy)
        local v107 = WordArt.Wide * u99.F;
        local v108 = WordArt.Tall * u99.F;
        local math_ceil_ret = math.ceil(u99.W + u99.F);
        local math_ceil_ret2 = math.ceil(v108);
        Frame.Size = UDim2.fromOffset(math_ceil_ret, math_ceil_ret2);
        local Small = WordArt.Small;
        local v109 = u25 and u99.F * math.max(Kit.Scale or 1, 0.01) < Small.Under;

        if v109 ~= u106 then
            u106 = v109;
            local v110;

            if v109 then
                v110 = Small.Image;
            else
                v110 = WordArt.Image;
            end;

            u104.Image = v110;
            local v111;

            if v109 then
                v111 = Vector2.zero;
            else
                v111 = WordArt.Word.Offset;
            end;

            u104.ImageRectOffset = v111;
            local v112;

            if v109 then
                v112 = Small.Size;
            else
                v112 = WordArt.Word.Size;
            end;

            u104.ImageRectSize = v112;
            u105.Visible = not v109;
        end;

        local v113;

        if v109 then
            v113 = UDim2.fromScale(Small.Wide * u99.F / math_ceil_ret, Small.Tall * u99.F / math_ceil_ret2);
        else
            v113 = UDim2.fromScale(v107 / math_ceil_ret, v108 / math_ceil_ret2);
        end;

        u104.Size = v113;
        u105.Size = UDim2.fromScale(v107 / math_ceil_ret, v108 / math_ceil_ret2);
        local v114 = math_ceil_ret / 2 + u99.Part.X;
        local v115 = math_ceil_ret2 / 2 + u99.Part.Y;
        u104.Position = UDim2.fromScale((v114 + (not (v109 and u95.Line) and 0 or Small.Nudge * u99.F)) / math_ceil_ret, v115 / math_ceil_ret2);
        u105.Position = UDim2.fromScale((v114 + (WordArt.Foot.X - 0.5) * v107) / math_ceil_ret, (v115 + (WordArt.Foot.Y - 0.5) * v108) / math_ceil_ret2);
    end;

    size();

    local function paint() -- Line: 498
        -- upvalues: u104 (copy), u105 (copy), u99 (copy)
        local Dim = u99.Dim;
        u104.ImageTransparency = u99.Dim;
        u105.ImageTransparency = Dim;
    end;

    local function motion() -- Line: 503
        -- upvalues: u99 (copy), Kit (ref), settings (ref), Detail (ref)
        if u99.Base.Ignite <= 0 or Kit.Reduced() then
            return "Off";
        end;

        local v116 = settings();
        local AudienceEffects = v116.AudienceEffects;
        local v117 = AudienceEffects ~= "Reduced" and AudienceEffects ~= "Off" and "Full" or AudienceEffects;

        return v117 == "Full" and (v116.ReducedParticles == true or Detail.Low()) and "Reduced" or v117;
    end;

    function u99.Rest() -- Line: 509
        -- upvalues: u99 (copy), UIScale (copy)
        if u99.Moved then
            u99.Moved = false;
            UIScale.Scale = 1;
        end;
    end;

    function u99.Frame(p118) -- Line: 515
        -- upvalues: u99 (copy), Frame (copy), u73 (ref), WordArt (ref), UIScale (copy)
        local v119 = p118 - u99.T0;

        if not u99.Stopped and (Frame.Parent and (u99.Alive == nil or u99.Alive())) and (u99.Hold == nil or u99.Hold - 0.05 > v119) then
            local v120 = v119 * u99.K;

            if WordArt.Every <= v120 then
                u99.Moved = true;
                UIScale.Scale = WordArt.Beat(v120);
            end;

            return;
        end;

        u73[u99] = nil;
        u99.Rest();
    end;

    function u99.Show(p121) -- Line: 528
        -- upvalues: u99 (copy), u104 (copy), u105 (copy), Kit (ref)
        u99.Lit = true;

        if p121 and p121 > 0 then
            for _, v in { u104, u105 } do
                Kit.tween(v, p121, {
                    ImageTransparency = u99.Dim
                }, Enum.EasingStyle.Linear);
            end;

            return;
        end;

        local Dim = u99.Dim;
        u104.ImageTransparency = u99.Dim;
        u105.ImageTransparency = Dim;
    end;

    function u99.Ignite() -- Line: 539
        -- upvalues: u99 (copy), Kit (ref), settings (ref), Detail (ref), UIScale (copy), u105 (copy)
        local v122;

        if u99.Base.Ignite <= 0 or Kit.Reduced() then
            v122 = "Off";
        else
            local v123 = settings();
            local AudienceEffects = v123.AudienceEffects;
            local v124 = AudienceEffects ~= "Reduced" and AudienceEffects ~= "Off" and "Full" or AudienceEffects;
            v122 = v124 == "Full" and (v123.ReducedParticles == true or Detail.Low()) and "Reduced" or v124;
        end;

        if v122 == "Off" then
            return;
        end;

        UIScale.Scale = 0;
        task.delay(0.2, function() -- Line: 544
            -- upvalues: u105 (ref), Kit (ref), UIScale (ref)
            if u105.Parent then
                Kit.tween(UIScale, 0.3, {
                    Scale = 1
                }, Enum.EasingStyle.Back);
            end;
        end);
    end;

    function u99.Start(p125) -- Line: 550
        -- upvalues: u99 (copy), settings (ref), Kit (ref), Detail (ref), u73 (ref), u76 (ref), u75 (ref), u74 (ref), RunService (ref), look (ref)
        local v126 = p125 or {};
        u99.T0 = v126.ShownAt or os.clock();
        local Alive = v126.Alive;
        local Calm = v126.Calm;
        u99.Hold = v126.Hold;
        u99.Alive = Alive;
        u99.Calm = Calm;
        local v127;

        if v126.Calm == nil then
            v127 = settings().ReducedFlashing == true;
        else
            v127 = v126.Calm;
        end;

        u99.K = v127 and 0.3 or 1;
        u99.Stopped = false;
        local v128;

        if u99.Base.Ignite <= 0 or Kit.Reduced() then
            v128 = "Off";
        else
            local v129 = settings();
            local AudienceEffects = v129.AudienceEffects;
            local v130 = AudienceEffects ~= "Reduced" and AudienceEffects ~= "Off" and "Full" or AudienceEffects;
            v128 = v130 == "Full" and (v129.ReducedParticles == true or Detail.Low()) and "Reduced" or v130;
        end;

        if v128 == "Full" then
            local v131 = u99;

            if not u73[v131] then
                u76 = u76 + 1;
                v131.Seq = u76;
                v131.Missed = 0;
                v131.Acc = 0;
                v131.On = v131.Tier == "Hero";
                u73[v131] = true;
            end;

            u75 = true;

            if u74 then
                return;
            end;

            local u132 = 0;
            u74 = RunService.Heartbeat:Connect(function(p133) -- Line: 413
                -- upvalues: u132 (ref), u75 (ref), look (ref), u73 (ref), u74 (ref)
                u132 = u132 + p133;

                if u75 or u132 >= 0.5 then
                    u75 = false;
                    u132 = 0;
                    look();

                    if next(u73) == nil then
                        u74:Disconnect();
                        u74 = nil;

                        return;
                    end;
                end;

                local os_clock_ret = os.clock();

                for i in u73 do
                    if i.Tier == "Hero" then
                        i.Frame(os_clock_ret, p133);
                    elseif i.On then
                        i.Acc = i.Acc + p133;

                        if i.Acc + 0.004 >= i.Step then
                            i.Frame(os_clock_ret, i.Acc);
                            i.Acc = 0;
                        end;
                    end;
                end;
            end);
        end;
    end;

    function u99.Stop() -- Line: 560
        -- upvalues: u99 (copy), u73 (ref)
        u99.Stopped = true;
        u73[u99] = nil;
        u99.Rest();
    end;

    function u99.FadeOut(p134) -- Line: 565
        -- upvalues: u99 (copy), u104 (copy), u105 (copy), Kit (ref)
        u99.Stop();

        for _, v in { u104, u105 } do
            Kit.tween(v, p134, {
                ImageTransparency = 1
            }, Enum.EasingStyle.Linear);
        end;
    end;

    function u99.SetDim(p135) -- Line: 571
        -- upvalues: u99 (copy), u104 (copy), u105 (copy)
        local v136 = tonumber(p135) or 0;
        local math_clamp_ret = math.clamp(v136, 0, 1);

        if math_clamp_ret ~= u99.Dim then
            u99.Dim = math_clamp_ret;

            if u99.Lit then
                local Dim = u99.Dim;
                u104.ImageTransparency = u99.Dim;
                u105.ImageTransparency = Dim;
            end;
        end;
    end;

    function u99.SetOnGold(p137) -- Line: 581
        -- upvalues: u99 (copy)
        u99.OnGold = p137 == true;
    end;

    function u99.Resize(p138, p139) -- Line: 584
        -- upvalues: u99 (copy), size (copy)
        if p138 ~= u99.F or p139 ~= u99.W then
            u99.F = p138;
            u99.W = p139;
            size();
        end;
    end;

    function u99.Move(p140, p141) -- Line: 590
        -- upvalues: Frame (copy), u99 (copy), size (copy)
        Frame.Position = p140;
        u99.Part = p141 or Vector2.zero;
        size();
    end;

    function u99.Destroy() -- Line: 595
        -- upvalues: u99 (copy), u73 (ref), Frame (copy)
        u99.Stopped = true;
        u73[u99] = nil;
        Frame:Destroy();
    end;

    Frame.Destroying:Connect(function() -- Line: 600
        -- upvalues: u99 (copy), u73 (ref)
        u99.Stopped = true;
        u73[u99] = nil;
    end);

    return u99;
end;

function u1.Make(p142, u143) -- Line: 615
    -- upvalues: u6 (copy), lookKey (copy), makeArt (copy), u2 (copy), Kit (copy), NumberSequence_new_ret (copy), chainScale (copy), u73 (copy), ratesFor (copy), settings (copy), u76 (ref), u75 (ref), u74 (ref), RunService (copy), look (copy)
    local u144 = not (u143.Tier and u6[u143.Tier]) and "Hero" or u143.Tier;

    if lookKey(u143.Text) == "Art" then
        return makeArt(p142, u143, u144);
    end;

    local v145 = u6[u144];
    local u146 = u2;
    local F = u143.F;
    local W = u143.W;
    local math_max_ret = math.max(Kit.Scale or 1, 0.01);
    local u147 = u143.Z or (u144 == "Hero" and 30 or (not p142:IsA("GuiObject") and 1 or p142.ZIndex) + 1);
    local Frame = Kit.new("Frame", {
        Name = "Fire",
        BackgroundTransparency = 1,
        AnchorPoint = u143.Anchor or Vector2.new(0.5, 0.5),
        Position = u143.Pos or UDim2.new(),
        Size = UDim2.fromOffset(W + F, F * 1.6),
        ZIndex = u147,
        Parent = p142
    });
    Frame:SetAttribute("ClipIntended", true);
    local v148 = u143.Rates or v145;
    local u149 = {
        Dim = 0,
        Lit = false,
        Stopped = false,
        Moved = false,
        On = false,
        K = 1,
        Box = Frame,
        Tier = u144,
        Step = v145.Step,
        F = F,
        W = W,
        Bounds = u143.Bounds,
        OnGold = u143.OnGold == true,
        T0 = os.clock(),
        Owe = { 0, 0 },
        Base = {
            Flames = v148.Flames or 0,
            Embers = v148.Embers or 0,
            Ignite = v148.Ignite or 0
        }
    };
    u149.Pools = (u149.Base.Flames > 0 or u149.Base.Embers > 0) and true or u149.Base.Ignite > 0;
    local u150 = {};

    local function small(p151) -- Line: 639
        -- upvalues: Kit (ref)
        return p151 * math.max(Kit.Scale or 1, 0.01) < 20;
    end;

    local function faceOf(p152) -- Line: 642
        -- upvalues: Kit (ref), u146 (copy)
        if p152 * math.max(Kit.Scale or 1, 0.01) < 20 then
            return u146.FontSmall;
        end;

        return u146.Font;
    end;

    local function thickOf(p153, p154, p155) -- Line: 645
        -- upvalues: Kit (ref)
        local v156;

        if p154 * math.max(Kit.Scale or 1, 0.01) < 20 then
            v156 = p153.LeastSmall;
        else
            v156 = p153.Least;
        end;

        return math.max(v156 / p155, p154 * p153.Thick);
    end;

    local function layer(p157, p158, p159, p160, p161, p162, p163, p164, p165, p166, p167) -- Line: 648
        -- upvalues: Kit (ref), F (copy), u146 (copy), u143 (copy), u147 (copy), Frame (copy), math_max_ret (copy), u150 (copy)
        local new = Kit.new;
        local v168 = {
            BackgroundTransparency = 1,
            TextTransparency = 1,
            TextWrapped = false,
            AutoLocalize = false,
            Name = p157
        };
        local v169;

        if F * math.max(Kit.Scale or 1, 0.01) < 20 then
            v169 = u146.FontSmall;
        else
            v169 = u146.Font;
        end;

        v168.FontFace = v169;
        v168.TextSize = F;
        v168.Text = u143.Text;
        v168.TextColor3 = p159;
        v168.Size = UDim2.fromScale(1, 1);
        v168.Position = UDim2.fromOffset(0, not p163 and 0 or math.max(1, F * p163));
        v168.ZIndex = u147 + p158;
        v168.Parent = Frame;
        local v170 = new("TextLabel", v168);
        v170:SetAttribute("OverlapOK", true);
        v170:SetAttribute("OffscreenOK", true);
        local v171 = {
            Label = v170,
            Rest = p166 or 0,
            StrokeRest = p162,
            Thick = p161,
            Least = p164 or 1,
            LeastSmall = p167 or (p164 or 1),
            Dy = p163,
            Kind = p165
        };
        local v172;

        if p160 then
            local new2 = Kit.new;
            local v173 = {
                Transparency = 1,
                Color = p160
            };
            local v174 = F;
            local v175;

            if v174 * math.max(Kit.Scale or 1, 0.01) < 20 then
                v175 = v171.LeastSmall;
            else
                v175 = v171.Least;
            end;

            v173.Thickness = math.max(v175 / math_max_ret, v174 * v171.Thick);
            v173.LineJoinMode = Enum.LineJoinMode.Round;
            v173.Parent = v170;
            v172 = new2("UIStroke", v173);
        else
            v172 = nil;
        end;

        v171.Stroke = v172;
        table.insert(u150, v171);

        return v170, v172;
    end;

    local u176 = nil;
    local u177, u178;

    if v145.Glow then
        local v179, v180 = layer("FireGlow", 0, u146.Glow, u146.GlowStroke, 0.16, 0.65, nil, 2, "Glow", 0.35);
        u177 = v179;
        u178 = v180;

        if v145.Pulse then
            u176 = Kit.new("UIScale", {
                Parent = u177
            });
        end;
    else
        u177 = nil;
        u178 = nil;
    end;

    local u181;

    if u149.Pools then
        u181 = Kit.new("Frame", {
            Name = "Flames",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ZIndex = u147 + 1,
            Parent = Frame
        });
    else
        u181 = nil;
    end;

    if v145.Outline then
        layer("FireOutline", 1, Kit.color("OnGold"), Kit.color("OnGold"), 0.12, 0, nil, 1.5, "Outline", 0);
    end;

    layer("FireRim", 2, u146.Rim, u146.RimStroke, 0.085, 0, 0.06, 1.5, nil, nil, 1);
    layer("FireEdge", 3, u146.Edge, u146.Edge, 0.035, 0, nil, 1, nil, nil, 0.5);
    local v182 = layer("FireFill", 4, Color3.new(1, 1, 1), nil, 0, 0);
    local UIGradient = Kit.new("UIGradient", {
        Rotation = 90,
        Color = u146.Fill,
        Parent = v182
    });
    local Vector2_new_ret = Vector2.new(1.2, 0);

    local function heatSeq() -- Line: 678
        -- upvalues: u149 (copy), Kit (ref)
        local v183 = u149.F * math.max(Kit.Scale or 1, 0.01) < 18 and 0.4 or 0.05;

        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.36, 1),
            NumberSequenceKeypoint.new(0.5, v183),
            NumberSequenceKeypoint.new(0.64, 1),
            NumberSequenceKeypoint.new(1, 1)
        });
    end;

    local u184 = {};

    for i = 1, v145.Heats do
        local v185 = layer("FireHeat" .. i, 5, u146.Heat, nil, 0, 0);
        u184[i] = Kit.new("UIGradient", {
            Rotation = 18,
            Offset = Vector2_new_ret,
            Transparency = heatSeq(),
            Parent = v185
        });
        local _ = i;
    end;

    local u186;

    if u149.Pools then
        u186 = Kit.new("Frame", {
            Name = "Embers",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ZIndex = u147 + 6,
            Parent = Frame
        });
    else
        u186 = nil;
    end;

    local u187 = {};
    local u188 = {};
    local u189 = 0;
    local u190 = 0;

    local function nextFlame() -- Line: 694
        -- upvalues: u187 (copy), Kit (ref), u147 (copy), u181 (copy), u146 (copy), NumberSequence_new_ret (ref), u189 (ref)
        if #u187 >= 18 then
            u189 = u189 % #u187 + 1;

            return u187[u189];
        end;

        local Frame2 = Kit.new("Frame", {
            Name = "Flame",
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 1),
            BackgroundColor3 = Color3.new(1, 1, 1),
            ZIndex = u147 + 1,
            Parent = u181
        }, { Kit.new("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }), Kit.new("UIGradient", {
                Rotation = 90,
                Color = u146.RayColor,
                Transparency = NumberSequence_new_ret
            }) });
        table.insert(u187, Frame2);

        return Frame2;
    end;

    local function nextEmber() -- Line: 706
        -- upvalues: u188 (copy), Kit (ref), u147 (copy), u186 (copy), u190 (ref)
        if #u188 >= 14 then
            u190 = u190 % #u188 + 1;

            return u188[u190];
        end;

        local Frame2 = Kit.new("Frame", {
            Name = "Ember",
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            ZIndex = u147 + 6,
            Parent = u186
        });
        table.insert(u188, Frame2);

        return Frame2;
    end;

    local function boxLeft() -- Line: 716
        -- upvalues: Frame (copy), chainScale (ref), u149 (copy)
        local Position = Frame.Position;
        local v191 = (Position.X.Scale == 0 or not (Frame.Parent and Frame.Parent:IsA("GuiObject"))) and 0 or Frame.Parent.AbsoluteSize.X / chainScale(Frame.Parent);

        return Position.X.Scale * v191 + Position.X.Offset - (u149.W + u149.F) * Frame.AnchorPoint.X;
    end;

    local function flame(p192) -- Line: 725
        -- upvalues: u181 (copy), u149 (copy), nextFlame (copy), Kit (ref)
        if not u181 then
            return;
        end;

        local F2 = u149.F;
        local W2 = u149.W;
        local v193 = nextFlame();
        local v194 = p192 and 1.35 or 1;
        local v195 = F2 * (0.05 + 0.04 * math.random()) * v194;
        local v196 = F2 * (0.35 + 0.25 * math.random()) * v194;
        local v197 = (W2 + F2) / 2 + (math.random() - 0.5) * W2 * 0.95;
        local v198 = F2 * 1.6 / 2 - F2 * (0.12 + 0.08 * math.random());
        local math_random_ret = math.random(-12, 12);
        local UDim2_fromOffset_ret = UDim2.fromOffset(v197, v198);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(v195, v196);
        v193.Position = UDim2_fromOffset_ret;
        v193.Size = UDim2_fromOffset_ret2;
        v193.Rotation = math_random_ret;
        v193.BackgroundTransparency = 0;
        local v199 = 0.45 + 0.3 * math.random();
        Kit.tween(v193, v199 * (p192 and 1.2 or 1), {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(v197 + (math.random() - 0.5) * F2 * 0.3, v198 - F2 * (0.25 + 0.25 * math.random()) * v194),
            Size = UDim2.fromOffset(v195 * 0.35, v196 * 0.9),
            Rotation = math_random_ret + math.random(-15, 15)
        }, Enum.EasingStyle.Quad);
    end;

    local function ember() -- Line: 743
        -- upvalues: u186 (copy), u149 (copy), nextEmber (copy), boxLeft (copy), u146 (copy), Kit (ref)
        if not u186 then
            return;
        end;

        local F2 = u149.F;
        local W2 = u149.W;
        local v200 = nextEmber();
        local v201 = F2 * (0.07 + 0.05 * math.random());
        local math_max_ret2 = math.max(3, v201);
        local v202 = math.random() - 0.5;
        local v203 = (W2 + F2) / 2 + v202 * W2 * 1.05;
        local v204 = F2 * 1.6 / 2 + F2 * (math.random() * 0.4 - 0.1);
        local v205 = v203 + (v202 < 0 and -1 or 1) * F2 * (0.4 + 0.8 * math.random());

        if u149.Bounds then
            local v206 = boxLeft();
            local v207 = u149.Bounds[1] - v206;
            local v208 = u149.Bounds[2] - v206;

            if v207 <= v208 then
                v203 = math.clamp(v203, v207, v208);
                v205 = math.clamp(v205, v207, v208);
            end;
        end;

        local UDim2_fromOffset_ret = UDim2.fromOffset(v203, v204);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(math_max_ret2, math_max_ret2);
        local v209 = u146.Dust[math.random(#u146.Dust)];
        v200.Position = UDim2_fromOffset_ret;
        v200.Size = UDim2_fromOffset_ret2;
        v200.Rotation = 45;
        v200.BackgroundColor3 = v209;
        v200.BackgroundTransparency = 0;
        local v210 = 0.8 + 0.6 * math.random();
        Kit.tween(v200, v210, {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(v205, v204 - F2 * (0.15 + 0.4 * math.random())),
            Size = UDim2.fromOffset(math_max_ret2 * 0.4, math_max_ret2 * 0.4),
            Rotation = 45 + math.random(-90, 90)
        }, Enum.EasingStyle.Quad);
    end;

    local function restOf(p211) -- Line: 769
        -- upvalues: u149 (copy)
        local Rest = p211.Rest;
        local StrokeRest = p211.StrokeRest;

        if p211.Kind == "Glow" and u149.OnGold then
            Rest = 1;
            StrokeRest = 1;
        elseif p211.Kind == "Outline" and not u149.OnGold then
            Rest = 1;
            StrokeRest = 1;
        end;

        if u149.Dim > 0 then
            Rest = Rest + (1 - Rest) * u149.Dim;

            if StrokeRest then
                return Rest, StrokeRest + (1 - StrokeRest) * u149.Dim;
            end;
        end;

        return Rest, StrokeRest;
    end;

    local function u214() -- Line: 780
        -- upvalues: u150 (copy), restOf (copy)
        for _, v in u150 do
            local v212, v213 = restOf(v);
            v.Label.TextTransparency = v212;

            if v.Stroke and v213 then
                v.Stroke.Transparency = v213;
            end;
        end;
    end;

    local function dimmed(p215) -- Line: 789
        -- upvalues: u149 (copy)
        if u149.Dim > 0 then
            return p215 + (1 - p215) * u149.Dim;
        end;

        return p215;
    end;

    local function step(p216, p217) -- Line: 793
        -- upvalues: u149 (copy), UIGradient (copy), u176 (ref), u184 (copy), u177 (ref), u178 (ref), flame (copy), ember (copy)
        local K = u149.K;
        UIGradient.Offset = Vector2.new(0, math.sin(p216 * 2.3 * K) * 0.06);
        UIGradient.Rotation = math.sin(p216 * 1.4 * K) * 9 + 90;

        if u176 then
            u176.Scale = math.sin(p216 * 3.1 * K) * 0.035 + 1;
        end;

        for i, v in u184 do
            v.Offset = Vector2.new(math.min(1, (p216 * K / 1.5 + (i - 1) * 0.5) % 1 / 0.45) * 1.5 + -0.75, 0);
        end;

        if u149.Lit and (u177 and not u149.OnGold) then
            local v218 = math.sin(p216 * 9.1 * K + 0.7) * 0.14 + 0.6;

            if u149.Dim > 0 then
                v218 = v218 + (1 - v218) * u149.Dim;
            end;

            u178.Transparency = v218;
            local v219 = math.sin(p216 * 7.3 * K + 2.1) * 0.1 + 0.38;

            if u149.Dim > 0 then
                v219 = v219 + (1 - v219) * u149.Dim;
            end;

            u177.TextTransparency = v219;
        end;

        u149.Moved = true;
        local Rates = u149.Rates;

        if Rates then
            local Owe = u149.Owe;
            Owe[1] = Owe[1] + (u149.Hold and p216 >= u149.Hold - 0.6 and 0 or p217 * Rates.Flames);
            local Owe2 = u149.Owe;
            Owe2[2] = Owe2[2] + (u149.Hold and p216 >= u149.Hold - 1 and 0 or p217 * Rates.Embers);

            while u149.Owe[1] >= 1 do
                local Owe3 = u149.Owe;
                Owe3[1] = Owe3[1] - 1;
                flame(false);
            end;

            while u149.Owe[2] >= 1 do
                local Owe3 = u149.Owe;
                Owe3[2] = Owe3[2] - 1;
                ember();
            end;
        end;
    end;

    function u149.Rest() -- Line: 828
        -- upvalues: u149 (copy), UIGradient (copy), u176 (ref), u184 (copy), Vector2_new_ret (copy), u214 (copy)
        if not u149.Moved then
            return;
        end;

        u149.Moved = false;
        UIGradient.Offset = Vector2.zero;
        UIGradient.Rotation = 90;

        if u176 then
            u176.Scale = 1;
        end;

        for _, v in u184 do
            v.Offset = Vector2_new_ret;
        end;

        if u149.Lit then
            u214();
        end;
    end;

    function u149.Frame(p220, p221) -- Line: 844
        -- upvalues: u149 (copy), Frame (copy), u73 (ref), u144 (copy), step (copy)
        local v222 = p220 - u149.T0;
        local math_min_ret = math.min(p221, 0.1);

        if not u149.Stopped and (Frame.Parent and (u149.Alive == nil or u149.Alive())) and (u149.Hold == nil or u149.Hold - 0.05 > v222) then
            step(v222, math_min_ret);

            return;
        end;

        u73[u149] = nil;

        if u144 ~= "Hero" then
            u149.Rest();
        end;
    end;

    function u149.Show(p223) -- Line: 857
        -- upvalues: u149 (copy), u150 (copy), restOf (copy), Kit (ref)
        local v224 = p223 or 0;

        if v224 <= 0 then
            u149.Lit = true;
        else
            task.delay(v224, function() -- Line: 863
                -- upvalues: u149 (ref)
                u149.Lit = true;
            end);
        end;

        for _, v in u150 do
            local v225, v226 = restOf(v);

            if v224 <= 0 then
                v.Label.TextTransparency = v225;
            else
                Kit.tween(v.Label, v224, {
                    TextTransparency = v225
                }, Enum.EasingStyle.Linear);
            end;

            if v.Stroke and v226 then
                if v224 <= 0 then
                    v.Stroke.Transparency = v226;
                else
                    Kit.tween(v.Stroke, v224, {
                        Transparency = v226
                    }, Enum.EasingStyle.Linear);
                end;
            end;
        end;
    end;

    function u149.Ignite(p227) -- Line: 883
        -- upvalues: u149 (copy), ratesFor (ref), flame (copy), ember (copy)
        u149.Rates = u149.Rates or ratesFor(u149.Base);
        local v228 = p227 or u149.Rates.Ignite;

        for i = 1, v228 do
            flame(true);
            local _ = i;
        end;

        for i = 1, math.floor(v228 / 2) do
            ember();
            local _ = i;
        end;
    end;

    function u149.Start(p229) -- Line: 893
        -- upvalues: u149 (copy), ratesFor (ref), settings (ref), u73 (ref), u76 (ref), u75 (ref), u74 (ref), RunService (ref), look (ref)
        local v230 = p229 or {};
        u149.T0 = v230.ShownAt or os.clock();
        local Alive = v230.Alive;
        u149.Hold = v230.Hold;
        u149.Alive = Alive;
        u149.Rates = u149.Rates or ratesFor(u149.Base);
        u149.Calm = v230.Calm;
        local v231;

        if v230.Calm == nil then
            v231 = settings().ReducedFlashing == true;
        else
            v231 = v230.Calm;
        end;

        u149.K = v231 and 0.3 or 1;
        u149.Owe = { 0, 0 };
        u149.Stopped = false;
        local v232 = u149;

        if not u73[v232] then
            u76 = u76 + 1;
            v232.Seq = u76;
            v232.Missed = 0;
            v232.Acc = 0;
            v232.On = v232.Tier == "Hero";
            u73[v232] = true;
        end;

        u75 = true;

        if u74 then
            return;
        end;

        local u233 = 0;
        u74 = RunService.Heartbeat:Connect(function(p234) -- Line: 413
            -- upvalues: u233 (ref), u75 (ref), look (ref), u73 (ref), u74 (ref)
            u233 = u233 + p234;

            if u75 or u233 >= 0.5 then
                u75 = false;
                u233 = 0;
                look();

                if next(u73) == nil then
                    u74:Disconnect();
                    u74 = nil;

                    return;
                end;
            end;

            local os_clock_ret = os.clock();

            for i in u73 do
                if i.Tier == "Hero" then
                    i.Frame(os_clock_ret, p234);
                elseif i.On then
                    i.Acc = i.Acc + p234;

                    if i.Acc + 0.004 >= i.Step then
                        i.Frame(os_clock_ret, i.Acc);
                        i.Acc = 0;
                    end;
                end;
            end;
        end);
    end;

    function u149.Stop() -- Line: 904
        -- upvalues: u149 (copy), u73 (ref), u144 (copy)
        u149.Stopped = true;
        u73[u149] = nil;

        if u144 ~= "Hero" then
            u149.Rest();
        end;
    end;

    function u149.FadeOut(p235) -- Line: 911
        -- upvalues: u149 (copy), u150 (copy), Kit (ref)
        u149.Stop();

        for _, v in u150 do
            Kit.tween(v.Label, p235, {
                TextTransparency = 1
            }, Enum.EasingStyle.Linear);

            if v.Stroke then
                Kit.tween(v.Stroke, p235, {
                    Transparency = 1
                }, Enum.EasingStyle.Linear);
            end;
        end;
    end;

    function u149.SetDim(p236) -- Line: 920
        -- upvalues: u149 (copy), u214 (copy)
        local v237 = tonumber(p236) or 0;
        local math_clamp_ret = math.clamp(v237, 0, 1);

        if math_clamp_ret ~= u149.Dim then
            u149.Dim = math_clamp_ret;

            if u149.Lit then
                u214();
            end;
        end;
    end;

    function u149.SetOnGold(p238) -- Line: 929
        -- upvalues: u149 (copy), u214 (copy)
        local v239 = p238 == true;

        if v239 ~= u149.OnGold then
            u149.OnGold = v239;

            if u149.Lit then
                u214();
            end;
        end;
    end;

    function u149.Resize(p240, p241) -- Line: 938
        -- upvalues: u149 (copy), Kit (ref), Frame (copy), u150 (copy), u146 (copy), heatSeq (copy), u184 (copy)
        if p240 == u149.F and p241 == u149.W then
            return;
        end;

        u149.F = p240;
        u149.W = p241;
        local math_max_ret2 = math.max(Kit.Scale or 1, 0.01);
        Frame.Size = UDim2.fromOffset(p241 + p240, p240 * 1.6);

        for _, v in u150 do
            v.Label.TextSize = p240;
            local Label = v.Label;
            local v242;

            if p240 * math.max(Kit.Scale or 1, 0.01) < 20 then
                v242 = u146.FontSmall;
            else
                v242 = u146.Font;
            end;

            Label.FontFace = v242;

            if v.Dy then
                v.Label.Position = UDim2.fromOffset(0, (math.max(1, p240 * v.Dy)));
            end;

            if v.Stroke then
                local Stroke = v.Stroke;
                local v243;

                if p240 * math.max(Kit.Scale or 1, 0.01) < 20 then
                    v243 = v.LeastSmall;
                else
                    v243 = v.Least;
                end;

                Stroke.Thickness = math.max(v243 / math_max_ret2, p240 * v.Thick);
            end;
        end;

        local v244 = heatSeq();

        for _, v in u184 do
            v.Transparency = v244;
        end;
    end;

    function u149.Move(p245) -- Line: 960
        -- upvalues: Frame (copy)
        Frame.Position = p245;
    end;

    function u149.Destroy() -- Line: 963
        -- upvalues: u149 (copy), u73 (ref), Frame (copy)
        u149.Stopped = true;
        u73[u149] = nil;
        Frame:Destroy();
    end;

    Frame.Destroying:Connect(function() -- Line: 968
        -- upvalues: u149 (copy), u73 (ref)
        u149.Stopped = true;
        u73[u149] = nil;
    end);

    return u149;
end;

local function rowSpans(p246, p247, p248, p249) -- Line: 978
    -- upvalues: Kit (copy)
    local v250 = 1;
    local v251 = nil;
    local v252 = {};

    while true do
        local string_find_ret, v253 = string.find(p246, "%S+", v250);

        if not string_find_ret then
            break;
        end;

        if v251 and Kit.measure(string.sub(p246, v251[1], v253), p247, p248).X <= p249 - 2 then
            v251[2] = v253;
        else
            if Kit.measure(string.sub(p246, string_find_ret, v253), p247, p248).X > p249 - 2 then
                return nil;
            end;

            v251 = { string_find_ret, v253 };
            table.insert(v252, v251);
        end;

        v250 = v253 + 1;
    end;

    return v252;
end;

function u1.Rows(p254, p255, p256, p257, p258) -- Line: 1002
    -- upvalues: rowSpans (copy)
    local v259 = rowSpans(p254, p255, p256, p257);

    if not (v259 and (not p258 or p258 >= #v259)) then
        return nil;
    end;

    local v260 = {};

    for i, v in v259 do
        v260[i] = string.sub(p254, v[1], v[2]);
    end;

    return v260;
end;

local u261 = {};

local function trimSep(p262) -- Line: 1018
    while true do
        local string_gsub_ret = string.gsub(p262, "%s+$", "");

        if string.sub(string_gsub_ret, -2) == "·" then
            string_gsub_ret = string.sub(string_gsub_ret, 1, -3);
        end;

        if string_gsub_ret == p262 then
            return p262;
        end;

        p262 = string_gsub_ret;
    end;
end;

local function lastFind(p263, p264) -- Line: 1031
    local v265 = 1;
    local v266 = nil;

    while true do
        local string_find_ret = string.find(p263, p264, v265, true);

        if not string_find_ret then
            break;
        end;

        v265 = string_find_ret + 1;
        v266 = string_find_ret;
    end;

    return v266;
end;

local function chars(p267) -- Line: 1042
    local v268 = {};

    if utf8.len(p267) then
        for _, v in utf8.codes(p267) do
            table.insert(v268, utf8.char(v));
        end;

        return v268;
    end;

    for i = 1, #p267 do
        v268[i] = string.sub(p267, i, i);
        local _ = i;
    end;

    return v268;
end;

local function shortenHead(p269, p270, p271) -- Line: 1058
    -- upvalues: chars (copy)
    if p270 <= 0 then
        return nil;
    end;

    local v272 = chars((string.sub(p269, 1, p270)));
    local string_sub_ret = string.sub(p269, p270 + 1);
    local v273 = #v272 - 1;
    local v274 = 1;
    local v275 = nil;

    while v274 <= v273 do
        local v276 = (v274 + v273) // 2;
        local v277 = string.gsub(table.concat(v272, "", 1, v276), "%s+$", "") .. "…" .. string_sub_ret;

        if p271(v277) then
            v274 = v276 + 1;
        else
            v273 = v276 - 1;
            v277 = v275;
        end;

        v275 = v277;
    end;

    return v275;
end;

local function shortenTail(p278, p279) -- Line: 1078
    -- upvalues: chars (copy)
    local v280 = chars(p278);
    local v281 = #v280 - 1;
    local v282 = 1;
    local v283 = nil;

    while v282 <= v281 do
        local v284 = (v282 + v281) // 2;
        local v285 = string.gsub(table.concat(v280, "", 1, v284), "%s+$", "") .. "…";

        if p279(v285) then
            v282 = v284 + 1;
        else
            v281 = v284 - 1;
            v285 = v283;
        end;

        v283 = v285;
    end;

    return v283 or (p279("") and "" or nil);
end;

local function rowY(p286, p287, p288, p289, p290, p291) -- Line: 1097
    local TextYAlignment = p286.TextYAlignment;
    local v292 = p288 * (p291 or 1);

    if TextYAlignment == Enum.TextYAlignment.Top then
        return p288 / 2 + (p290 - 1) * v292;
    end;

    if TextYAlignment == Enum.TextYAlignment.Bottom then
        return p287 - p288 / 2 - (p289 - p290) * v292;
    end;

    return p287 / 2 + (p290 - (p289 + 1) / 2) * v292;
end;

local function rowX(p293, p294, p295, p296, p297) -- Line: 1107
    local TextXAlignment = p293.TextXAlignment;
    local v298;

    if TextXAlignment == Enum.TextXAlignment.Left then
        v298 = 0;
    elseif TextXAlignment == Enum.TextXAlignment.Right then
        v298 = p294 - p295;
    else
        v298 = (p294 - p295) / 2;
    end;

    return v298 + p296 + p297 / 2;
end;

local function setText(p299, p300) -- Line: 1113
    local Label = p299.Label;
    p299.Set = p300;

    if not Label.RichText then
        Label.RichText = true;
    end;

    if Label.Text ~= p300 then
        Label.Text = p300;
    end;
end;

local function detach(p301) -- Line: 1124
    -- upvalues: u261 (copy)
    if u261[p301.Label] == p301 then
        u261[p301.Label] = nil;
    end;

    p301.Dead = true;

    for _, v in p301.Conns do
        v:Disconnect();
    end;

    table.clear(p301.Conns);

    if p301.Handle then
        p301.Handle.Destroy();
        p301.Handle = nil;
    end;

    local Label = p301.Label;

    if Label.RichText ~= p301.WasRich then
        Label.RichText = p301.WasRich;
    end;

    if Label.LineHeight ~= p301.WasLine then
        Label.LineHeight = p301.WasLine;
    end;
end;

local function plainWord(p302, p303) -- Line: 1148
    -- upvalues: colored (copy)
    if p302.Handle then
        p302.Handle.Destroy();
        p302.Handle = nil;
    end;

    local v304;

    if p302.Kind == "Attach" then
        if p302.Tier == "Button" then
            v304 = string.gsub(string.gsub(string.gsub(p302.Word, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
        else
            v304 = colored(p302.Word);
        end;
    elseif p302.Rich then
        v304 = p302.RichPre .. colored(p302.Word) .. p302.RichSuf;
    else
        v304 = string.gsub(string.gsub(string.gsub(p302.Pre, "&", "&amp;"), "<", "&lt;"), ">", "&gt;") .. colored(p302.Word) .. string.gsub(string.gsub(string.gsub(p302.Suf, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
    end;

    p302.Label.LineHeight = p302.WasLine;
    local Label = p302.Label;
    p302.Set = v304;

    if not Label.RichText then
        Label.RichText = true;
    end;

    if Label.Text ~= v304 then
        Label.Text = v304;
    end;

    p302.Key = p303;
    p302.Burning = false;
end;

local function burn(p305, p306, p307, p308, p309, p310, p311, p312) -- Line: 1167
    -- upvalues: u73 (copy), u1 (copy)
    local Label = p305.Label;
    p305.Set = p306;

    if not Label.RichText then
        Label.RichText = true;
    end;

    if Label.Text ~= p306 then
        Label.Text = p306;
    end;

    local Handle = p305.Handle;
    local Vector2_new_ret = Vector2.new(p309 % 1, p310 % 1);

    if Handle and (Handle.Box.Parent and not Handle.Stopped) then
        Handle.Resize(p307, p308);
        Handle.Move(UDim2.fromOffset(p309, p310), Vector2_new_ret);
        Handle.Bounds = p311;

        if not u73[Handle] then
            Handle.Start();
        end;
    else
        if Handle then
            Handle.Destroy();
        end;

        local Make = u1.Make;
        local Label2 = p305.Label;
        local v313 = {
            Text = p305.Word,
            F = p307,
            W = p308,
            Pos = UDim2.fromOffset(p309, p310),
            Part = Vector2_new_ret,
            Tier = p305.Tier,
            Bounds = p311,
            Rates = p305.Rates
        };
        local v314;

        if p305.OnGold == nil then
            v314 = false;
        else
            v314 = p305.OnGold();
        end;

        v313.OnGold = v314;
        v313.Line = p305.Kind ~= "Attach" and true or p305.Flush;
        local v315 = Make(Label2, v313);
        p305.Handle = v315;

        if p305.Dim then
            v315.SetDim(p305.Dim());
        end;

        v315.Show(0);

        if v315.Base.Ignite > 0 then
            v315.Ignite();
        end;

        v315.Start();
    end;

    p305.Key = p312;
    p305.Burning = true;
end;

local function placeOn(u316, u317) -- Line: 1197
    -- upvalues: chainScale (copy), Kit (copy), u1 (copy), u25 (ref), u73 (copy), plainWord (copy), lookKey (copy), burn (copy), trimSep (copy), rowSpans (copy), shortenHead (copy), shortenTail (copy), rowY (copy)
    local Label = u316.Label;

    if u316.Still or not Label.Parent then
        return;
    end;

    local v318 = chainScale(Label);
    local v319 = Label.AbsoluteSize.X / v318;
    local v320 = Label.AbsoluteSize.Y / v318;

    if v319 < 4 or v320 < 4 then
        return;
    end;

    local TextSize = Label.TextSize;
    local FontFace = Label.FontFace;
    local table_concat_ret = table.concat({
        math.floor(v319 + 0.5),
        math.floor(v320 + 0.5),
        TextSize,
        Label.TextXAlignment.Name,
        Label.TextYAlignment.Name,
        tostring(Label.TextWrapped),
        FontFace.Family,
        FontFace.Weight.Name,
        Kit.Scale or 1,
        Kit.MinText or 0,
        tostring(u1.Ready(u316.Word)),
        (tostring(u25))
    }, "|");

    if table_concat_ret == u316.Key then
        local Handle = u316.Handle;

        if u316.Burning and (Handle and not (Handle.Stopped or (not Handle.Box.Parent or u73[Handle]))) then
            Handle.Start();
        end;

        return;
    end;

    local function stale() -- Line: 1219
        -- upvalues: u316 (copy), u317 (copy)
        return u316.Dead or u316.Want ~= u317;
    end;

    local Word = u316.Word;

    if not u1.Ready(Word) then
        return plainWord(u316, table_concat_ret);
    end;

    local X = Kit.measure(Word, FontFace, TextSize).X;
    local Y = Kit.measure("Hg", FontFace, TextSize).Y;

    if u316.Dead or u316.Want ~= u317 then
        return;
    end;

    if u316.Kind == "Attach" then
        local v321 = u316.Tier == "Button";
        local v322 = v321 and lookKey(Word) == "Gold" and 10 or 0;
        local v323;

        if v321 then
            v323 = v320 - 6;
        elseif u316.Flush then
            v323 = v320;
        else
            v323 = v320 * 1.25;
        end;

        local v324, v325 = u1.Fit(X, TextSize, Vector2.new(v319 - v322, v323), Word, u316.Tier, FontFace, true);

        if u316.Dead or u316.Want ~= u317 then
            return;
        end;

        if not v324 then
            return plainWord(u316, table_concat_ret);
        end;

        if not u316.Flush then
            local v326;

            if v319 <= X then
                v326 = v319 / 2;
            else
                local TextXAlignment = Label.TextXAlignment;
                local v327;

                if TextXAlignment == Enum.TextXAlignment.Left then
                    v327 = 0;
                elseif TextXAlignment == Enum.TextXAlignment.Right then
                    v327 = v319 - X;
                else
                    v327 = (v319 - X) / 2;
                end;

                v326 = v327 + 0 + X / 2;
            end;

            local TextYAlignment = Label.TextYAlignment;
            local v328 = Y * 1;
            local v329;

            if TextYAlignment == Enum.TextYAlignment.Top then
                v329 = Y / 2 + 0 * v328;
            elseif TextYAlignment == Enum.TextYAlignment.Bottom then
                v329 = v320 - Y / 2 - 0 * v328;
            else
                v329 = v320 / 2 + 0 * v328;
            end;

            burn(u316, u316.Hidden, v324, X, v326, v329 + u1.Drop(Word, FontFace, TextSize, v324, true), { 2, v319 - 2 }, table_concat_ret);

            return;
        end;

        local v330 = v324 * v325;
        local v331 = lookKey(Word) ~= "Gold" and 0 or v324 * 0.1;
        local TextYAlignment = Label.TextYAlignment;
        local v332 = Y * 1;
        local v333;

        if TextYAlignment == Enum.TextYAlignment.Top then
            v333 = Y / 2 + 0 * v332;
        elseif TextYAlignment == Enum.TextYAlignment.Bottom then
            v333 = v320 - Y / 2 - 0 * v332;
        else
            v333 = v320 / 2 + 0 * v332;
        end;

        burn(u316, u316.Hidden, v324, v330, v331 + v330 / 2, v333 + u1.Drop(Word, FontFace, TextSize, v324, true), { 2, v319 - 2 }, table_concat_ret);

        return;
    end;

    local function M(p334) -- Line: 1256
        -- upvalues: Kit (ref), FontFace (copy), TextSize (copy)
        return Kit.measure(p334, FontFace, TextSize).X;
    end;

    local Pre = u316.Pre;
    local Suf = u316.Suf;
    local v335 = nil;
    local u336 = nil;
    local v337;

    if Label.TextWrapped and not u316.Rich then
        local MaxRows = u316.MaxRows;

        if not MaxRows then
            if Label.AutomaticSize == Enum.AutomaticSize.Y or Label.AutomaticSize == Enum.AutomaticSize.XY then
                MaxRows = 99;
            else
                local math_floor_ret = math.floor((v320 + 1) / Y);
                MaxRows = math.max(1, math_floor_ret);
            end;
        end;

        if u316.RowsMode == "Own" then
            local v338 = trimSep(Pre);
            local v339 = Word .. Suf;
            local v340 = v338 == "" and {} or rowSpans(v338, FontFace, TextSize, v319);
            local v341 = rowSpans(v339, FontFace, TextSize, v319);

            if u316.Dead or u316.Want ~= u317 then
                return;
            end;

            if not (v340 and (v341 and MaxRows >= #v340 + #v341)) then
                return plainWord(u316, table_concat_ret);
            end;

            v337 = {};

            for _, v in v340 do
                local string_sub_ret = string.sub(v338, v[1], v[2]);
                table.insert(v337, string_sub_ret);
            end;

            v335 = #v337 + 1;
            u336 = "";

            for _, v in v341 do
                local string_sub_ret = string.sub(v339, v[1], v[2]);
                table.insert(v337, string_sub_ret);
            end;
        else
            local v342 = rowSpans(u316.Plain, FontFace, TextSize, v319);

            if u316.Dead or u316.Want ~= u317 then
                return;
            end;

            if not v342 or MaxRows < #v342 then
                return plainWord(u316, table_concat_ret);
            end;

            v337 = {};

            for i, v in v342 do
                v337[i] = string.sub(u316.Plain, v[1], v[2]);

                if u316.At >= v[1] and u316.At + #Word - 1 <= v[2] then
                    u336 = string.sub(u316.Plain, v[1], u316.At - 1);
                    v335 = i;
                end;
            end;

            if not v335 then
                return plainWord(u316, table_concat_ret);
            end;
        end;
    else
        local u343 = v319 - 2;

        if u343 < Kit.measure(Pre .. Word .. Suf, FontFace, TextSize).X then
            if u316.Rich then
                return plainWord(u316, table_concat_ret);
            end;

            local v344 = u316.Cut or #trimSep(Pre);
            u336 = shortenHead(Pre, math.clamp(v344, 0, #Pre), function(p345) -- Line: 1312
                -- upvalues: Word (copy), Suf (ref), Kit (ref), FontFace (copy), TextSize (copy), u343 (copy)
                return Kit.measure(p345 .. Word .. Suf, FontFace, TextSize).X <= u343;
            end);

            if not u336 then
                u336 = shortenHead(Pre, math.clamp(v344, 0, #Pre), function(p346) -- Line: 1318
                    -- upvalues: Word (copy), Kit (ref), FontFace (copy), TextSize (copy), u343 (copy)
                    return Kit.measure(p346 .. Word, FontFace, TextSize).X <= u343;
                end) or Pre;
                local v348 = shortenTail(Suf, function(p347) -- Line: 1321
                    -- upvalues: u336 (ref), Word (copy), Kit (ref), FontFace (copy), TextSize (copy), u343 (copy)
                    return Kit.measure(u336 .. Word .. p347, FontFace, TextSize).X <= u343;
                end);

                if not v348 then
                    if not u316.Dead and u316.Want == u317 then
                        return plainWord(u316, table_concat_ret);
                    end;

                    return;
                end;

                Suf = v348;
            end;

            if u316.Dead or u316.Want ~= u317 then
                return;
            end;
        else
            u336 = Pre;
        end;

        v337 = { u336 .. Word .. Suf };
        v335 = 1;
    end;

    local v349 = v337[v335];
    local X2 = Kit.measure(v349, FontFace, TextSize).X;
    local v350 = u336 == "" and 0 or Kit.measure(u336 .. Word, FontFace, TextSize).X - X;

    if u316.Dead or u316.Want ~= u317 then
        return;
    end;

    local TextXAlignment = Label.TextXAlignment;
    local v351;

    if TextXAlignment == Enum.TextXAlignment.Left then
        v351 = 0;
    elseif TextXAlignment == Enum.TextXAlignment.Right then
        v351 = v319 - X2;
    else
        v351 = (v319 - X2) / 2;
    end;

    local v352 = v351 + v350 + X / 2;
    local v353 = #v337 <= 1 and 1 or u1.RowGap(Word);
    local v354 = rowY(Label, v320, Y, #v337, v335, v353);
    local v355 = lookKey(Word) == "Gold" and 0.35 or 0.3;
    local v356 = 2 * (math.min(v352, v319 - v352) + v355 / 2 * TextSize);
    local math_min_ret = math.min(X + v355 * TextSize, v356);

    if #v337 <= 1 and not Label.TextWrapped then
        local math_max_ret = math.max(v320, Y);
        Y = math.min(math_max_ret, Y * 1.6);
    end;

    local v357 = u1.Fit(X, TextSize, Vector2.new(math_min_ret, Y * 1.25), Word, v353 > 1 and "Rows" or u316.Tier, FontFace);

    if u316.Dead or u316.Want ~= u317 then
        return;
    end;

    if not v357 then
        return plainWord(u316, table_concat_ret);
    end;

    local v358, v359 = u1.Place(Word, FontFace, TextSize, v357, X);

    if u316.Dead or u316.Want ~= u317 then
        return;
    end;

    local v360 = X2 + v359 - X;
    local TextXAlignment2 = Label.TextXAlignment;
    local v361;

    if TextXAlignment2 == Enum.TextXAlignment.Left then
        v361 = 0;
    elseif TextXAlignment2 == Enum.TextXAlignment.Right then
        v361 = v319 - v360;
    else
        v361 = (v319 - v360) / 2;
    end;

    if v349 == Word then
        v358 = nil;
    end;

    local v362;

    if u316.Rich then
        v362 = u316.RichPre .. u1.Hide(string.gsub(string.gsub(string.gsub(Word, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), v358) .. u316.RichSuf;
    else
        local v363 = {};

        for i, v in v337 do
            if i == v335 then
                local string_gsub_ret = string.gsub(string.gsub(string.gsub(u336, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
                local v364 = u1.Hide(string.gsub(string.gsub(string.gsub(Word, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), v358);
                local string_sub_ret = string.sub(v, #u336 + #Word + 1);
                v363[i] = string_gsub_ret .. v364 .. string.gsub(string.gsub(string.gsub(string_sub_ret, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
            else
                v363[i] = string.gsub(string.gsub(string.gsub(v, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
            end;
        end;

        v362 = table.concat(v363, "\n");
    end;

    if v353 <= 1 then
        v353 = u316.WasLine;
    end;

    Label.LineHeight = v353;
    burn(u316, v362, v357, v359, v361 + v350 + v359 / 2, v354 + u1.Drop(Word, FontFace, TextSize, v357), { 2, v319 - 2 }, table_concat_ret);
end;

local function schedule(u365) -- Line: 1386
    -- upvalues: placeOn (copy), plainWord (copy)
    if u365.Dead then
        return;
    end;

    u365.Want = u365.Want + 1;
    local Want = u365.Want;
    task.defer(function() -- Line: 1392
        -- upvalues: u365 (copy), Want (copy), placeOn (ref), plainWord (ref)
        if u365.Dead or u365.Want ~= Want then
            return;
        end;

        local success, result = pcall(placeOn, u365, Want);

        if not (success or u365.Dead) then
            warn("[JBS] fire word:", result);
            pcall(plainWord, u365, nil);
        end;
    end);
end;

task.spawn(function() -- Line: 1407
    -- upvalues: WordArt (copy), ContentProvider (copy), u24 (ref), u261 (copy), placeOn (copy), plainWord (copy), u25 (ref)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Image = WordArt.Image;

    for i = 1, 6 do
        pcall(function() -- Line: 1411
            -- upvalues: ContentProvider (ref), ImageLabel (copy), u24 (ref)
            ContentProvider:PreloadAsync({ ImageLabel }, function(p366, p367) -- Line: 1412
                -- upvalues: u24 (ref)
                u24 = u24 or p367 == Enum.AssetFetchStatus.Success;
            end);
        end);

        if u24 then
            break;
        end;

        task.wait(i * 5);
        local _ = i;
    end;

    for _, v in u261 do
        if not v.Dead then
            v.Want = v.Want + 1;
            local Want = v.Want;
            task.defer(function() -- Line: 1392
                -- upvalues: v (copy), Want (copy), placeOn (ref), plainWord (ref)
                if v.Dead or v.Want ~= Want then
                    return;
                end;

                local success, result = pcall(placeOn, v, Want);

                if not (success or v.Dead) then
                    warn("[JBS] fire word:", result);
                    pcall(plainWord, v, nil);
                end;
            end);
        end;
    end;

    if WordArt.Small.Image ~= "" then
        ImageLabel.Image = WordArt.Small.Image;

        for i = 1, 3 do
            pcall(function() -- Line: 1427
                -- upvalues: ContentProvider (ref), ImageLabel (copy), u25 (ref)
                ContentProvider:PreloadAsync({ ImageLabel }, function(p368, p369) -- Line: 1428
                    -- upvalues: u25 (ref)
                    u25 = u25 or p369 == Enum.AssetFetchStatus.Success;
                end);
            end);

            if u25 then
                break;
            end;

            task.wait(i * 5);
            local _ = i;
        end;

        if u25 then
            for _, v in u261 do
                if not v.Dead then
                    v.Want = v.Want + 1;
                    local Want = v.Want;
                    task.defer(function() -- Line: 1392
                        -- upvalues: v (copy), Want (copy), placeOn (ref), plainWord (ref)
                        if v.Dead or v.Want ~= Want then
                            return;
                        end;

                        local success, result = pcall(placeOn, v, Want);

                        if not (success or v.Dead) then
                            warn("[JBS] fire word:", result);
                            pcall(plainWord, v, nil);
                        end;
                    end);
                end;
            end;
        end;
    end;

    ImageLabel:Destroy();
end);

local function attach(u370, u371) -- Line: 1446
    -- upvalues: u261 (copy), detach (copy), placeOn (copy), plainWord (copy), Kit (copy)
    local v372 = u261[u370];

    if v372 then
        detach(v372);
    end;

    local RichText = u370.RichText;
    local LineHeight = u370.LineHeight;
    u371.Label = u370;
    u371.Conns = {};
    u371.WasRich = RichText;
    u371.WasLine = LineHeight;
    u371.Want = 0;
    u371.Dead = false;
    u261[u370] = u371;

    local function again() -- Line: 1453
        -- upvalues: u371 (copy), placeOn (ref), plainWord (ref)
        local u373 = u371;

        if u373.Dead then
            return;
        end;

        u373.Want = u373.Want + 1;
        local Want = u373.Want;
        task.defer(function() -- Line: 1392
            -- upvalues: u373 (copy), Want (copy), placeOn (ref), plainWord (ref)
            if u373.Dead or u373.Want ~= Want then
                return;
            end;

            local success, result = pcall(placeOn, u373, Want);

            if not (success or u373.Dead) then
                warn("[JBS] fire word:", result);
                pcall(plainWord, u373, nil);
            end;
        end);
    end;

    for _, v in { "AbsoluteSize", "TextSize", "TextXAlignment", "TextYAlignment", "TextWrapped", "FontFace" } do
        local Conns = u371.Conns;
        local PropertyChangedSignal = u370:GetPropertyChangedSignal(v);
        table.insert(Conns, PropertyChangedSignal:Connect(again));
    end;

    table.insert(u371.Conns, Kit.Resized:Connect(again));
    table.insert(u371.Conns, u370.AncestryChanged:Connect(again));
    table.insert(u371.Conns, u370.Destroying:Connect(function() -- Line: 1461
        -- upvalues: detach (ref), u371 (copy)
        detach(u371);
    end));
    local Conns = u371.Conns;
    local PropertyChangedSignal = u370:GetPropertyChangedSignal("Text");
    table.insert(Conns, PropertyChangedSignal:Connect(function() -- Line: 1465
        -- upvalues: u371 (copy), u370 (copy), detach (ref)
        if not u371.Dead and u370.Text ~= u371.Set then
            detach(u371);
        end;
    end));
end;

function u1.AttachLabel(p374, p375) -- Line: 1476
    -- upvalues: plainOf (copy), attach (copy), u1 (copy), placeOn (copy), plainWord (copy)
    local v376 = p375 or {};
    local v377 = plainOf(p374.Text);

    if v376.Upper then
        v377 = string.upper(v377);
    end;

    local Button = v376.Button;
    local u378 = {
        Kind = "Attach",
        Word = v377,
        Tier = v376.Tier or (Button and "Button" or "Inline"),
        Rates = v376.Rates,
        Flush = v376.Flush == true
    };

    if Button then
        function u378.OnGold() -- Line: 1485
            -- upvalues: Button (copy)
            return Button:GetAttribute("Style") == "Gold";
        end;

        function u378.Dim() -- Line: 1488
            -- upvalues: Button (copy)
            return Button:GetAttribute("Disabled") == true and 0.45 or 0;
        end;
    end;

    attach(p374, u378);

    if Button then
        for _, v in { "Style", "Disabled" } do
            local Conns = u378.Conns;
            local AttributeChangedSignal = Button:GetAttributeChangedSignal(v);
            table.insert(Conns, AttributeChangedSignal:Connect(function() -- Line: 1495
                -- upvalues: u378 (copy)
                local Handle = u378.Handle;

                if Handle then
                    Handle.SetOnGold(u378.OnGold());
                    Handle.SetDim(u378.Dim());
                end;
            end));
        end;
    end;

    u378.Hidden = u1.Hide((string.gsub(string.gsub(string.gsub(v377, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")));
    local Hidden = u378.Hidden;
    local Label = u378.Label;
    u378.Set = Hidden;

    if not Label.RichText then
        Label.RichText = true;
    end;

    if Label.Text ~= Hidden then
        Label.Text = Hidden;
    end;

    if u378.Dead then
        return u378;
    end;

    u378.Want = u378.Want + 1;
    local Want = u378.Want;
    task.defer(function() -- Line: 1392
        -- upvalues: u378 (copy), Want (copy), placeOn (ref), plainWord (ref)
        if u378.Dead or u378.Want ~= Want then
            return;
        end;

        local success, result = pcall(placeOn, u378, Want);

        if not (success or u378.Dead) then
            warn("[JBS] fire word:", result);
            pcall(plainWord, u378, nil);
        end;
    end);

    return u378;
end;

function u1.Inline(p379, p380, p381, p382) -- Line: 1518
    -- upvalues: u1 (copy), lastFind (copy), u261 (copy), detach (copy), attach (copy), placeOn (copy), plainWord (copy)
    local v383 = p382 or {};

    if type(p381) == "string" and v383.Upper then
        p381 = string.upper(p381);
    end;

    local Rich = v383.Rich;
    local v384 = u1.Text(p381);

    if v384 == p381 or type(p380) ~= "string" then
        v384 = p381;
    else
        local v385 = v383.At or lastFind(p380, p381);
        local v386;

        if Rich then
            v386 = lastFind(Rich, p381);
        else
            v386 = Rich;
        end;

        if v385 and (string.sub(p380, v385, v385 + #p381 - 1) == p381 and (not Rich or v386)) then
            p380 = string.sub(p380, 1, v385 - 1) .. v384 .. string.sub(p380, v385 + #p381);

            if Rich then
                Rich = string.sub(Rich, 1, v386 - 1) .. v384 .. string.sub(Rich, v386 + #p381);
            end;
        else
            v384 = p381;
        end;
    end;

    local v387 = u261[p379];

    if v387 and (v387.Kind == "Inline" and (v387.Plain == p380 and (v387.Word == v384 and (v387.RichSrc == Rich and (v387.RowsMode == (v383.Rows or "Wrap") and (v387.At0 == v383.At and (v387.Cut == v383.Cut and v387.Tier == (v383.Tier or "Inline")))))))) then
        if p379.Text ~= v387.Set then
            local Set = v387.Set;
            local Label = v387.Label;
            v387.Set = Set;

            if not Label.RichText then
                Label.RichText = true;
            end;

            if Label.Text ~= Set then
                Label.Text = Set;
            end;
        end;

        return v387;
    end;

    local v388;

    if type(v384) == "string" and v384 ~= "" then
        v388 = type(p380) == "string";
    else
        v388 = false;
    end;

    local v389;

    if v388 then
        v389 = v383.At or lastFind(p380, v384);
    else
        v389 = nil;
    end;

    local v390;

    if v389 and Rich then
        v390 = lastFind(Rich, v384);
    else
        v390 = nil;
    end;

    if not (v389 and (string.sub(p380, v389, v389 + #v384 - 1) == v384 and (not Rich or v390))) then
        if v387 then
            detach(v387);
        end;

        p379.Text = Rich or (type(p380) ~= "string" and "" or p380);

        return nil;
    end;

    local u391 = {
        Kind = "Inline",
        Plain = p380,
        Word = v384,
        At = v389,
        At0 = v383.At,
        Cut = v383.Cut,
        RowsMode = v383.Rows or "Wrap",
        MaxRows = v383.MaxRows,
        Tier = v383.Tier or "Inline",
        Rates = v383.Rates,
        RichSrc = Rich,
        Pre = string.sub(p380, 1, v389 - 1),
        Suf = string.sub(p380, v389 + #v384)
    };

    if v390 then
        local string_sub_ret = string.sub(Rich, 1, v390 - 1);
        local string_sub_ret2 = string.sub(Rich, v390 + #v384);
        u391.Rich = true;
        u391.RichPre = string_sub_ret;
        u391.RichSuf = string_sub_ret2;
    end;

    attach(p379, u391);
    local v392;

    if u391.Rich then
        v392 = u391.RichPre;
    else
        v392 = string.gsub(string.gsub(string.gsub(u391.Pre, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
    end;

    local v393 = u1.Hide((string.gsub(string.gsub(string.gsub(v384, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")));
    local v394;

    if u391.Rich then
        v394 = u391.RichSuf;
    else
        v394 = string.gsub(string.gsub(string.gsub(u391.Suf, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
    end;

    local v395 = v392 .. v393 .. v394;
    local Label = u391.Label;
    u391.Set = v395;

    if not Label.RichText then
        Label.RichText = true;
    end;

    if Label.Text ~= v395 then
        Label.Text = v395;
    end;

    if u391.Dead then
        return u391;
    end;

    u391.Want = u391.Want + 1;
    local Want = u391.Want;
    task.defer(function() -- Line: 1392
        -- upvalues: u391 (copy), Want (copy), placeOn (ref), plainWord (ref)
        if u391.Dead or u391.Want ~= Want then
            return;
        end;

        local success, result = pcall(placeOn, u391, Want);

        if not (success or u391.Dead) then
            warn("[JBS] fire word:", result);
            pcall(plainWord, u391, nil);
        end;
    end);

    return u391;
end;

function u1.Clear(p396) -- Line: 1567
    -- upvalues: u261 (copy), detach (copy)
    local v397 = u261[p396];

    if v397 then
        detach(v397);
    end;
end;

function u1.SetLine(p398, p399, p400, p401) -- Line: 1575
    -- upvalues: u1 (copy)
    if p400 then
        return u1.Inline(p398, p399, p400, p401);
    end;

    u1.Clear(p398);
    p398.Text = p399;

    return nil;
end;

function u1.Still(p402) -- Line: 1585
    -- upvalues: u73 (copy), u261 (copy)
    for i in u73 do
        if i.Box:IsDescendantOf(p402) then
            i.Stop();
        end;
    end;

    for i, v in u261 do
        if i == p402 or i:IsDescendantOf(p402) then
            v.Still = true;

            if v.Handle then
                v.Handle.Stop();
            end;
        end;
    end;
end;

function u1.DevState() -- Line: 1602
    -- upvalues: u73 (copy), u261 (copy), plainOf (copy), u74 (ref), u1 (copy), u24 (ref)
    local v403 = {};
    local v404 = 0;

    for i in u73 do
        v403[i.Tier] = (v403[i.Tier] or 0) + 1;

        if i.On then
            v404 = v404 + 1;
        end;
    end;

    local v405 = {};

    for i, v in u261 do
        local Handle = v.Handle;
        local v406 = {
            Name = i:GetFullName(),
            Kind = v.Kind,
            Tier = v.Tier,
            Burning = v.Burning == true
        };
        local v407;

        if Handle then
            v407 = Handle.F;
        else
            v407 = Handle;
        end;

        v406.F = v407;
        local v408;

        if Handle then
            v408 = Handle.W;
        else
            v408 = Handle;
        end;

        v406.W = v408;

        if Handle then
            Handle = Handle.On;
        end;

        v406.On = Handle;
        v406.Text = plainOf(i.Text);
        table.insert(v405, v406);
    end;

    return {
        Live = v403,
        Moving = v404,
        Looping = u74 ~= nil,
        Labels = v405,
        Least = u1.Least(),
        ArtReady = u24
    };
end;

return u1;