-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Products = require(Shared.Products);
local Season = require(Shared:WaitForChild("Season"));
local StockView = require(Shared:WaitForChild("StockView"));
local KitOwned = require(script.Parent:WaitForChild("KitOwned"));
local u1 = nil;
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;

local function deps() -- Line: 97
    -- upvalues: u1 (ref), u2 (ref), u3 (ref), u7 (ref), u4 (ref), u6 (ref), u5 (ref)
    if u1 then
        return;
    end;

    u1 = require(script.Parent:WaitForChild("AvatarPreview"));
    u2 = require(script.Parent:WaitForChild("KitViewer"));
    u3 = require(script.Parent:WaitForChild("ShopArt"));
    u7 = require(script.Parent:WaitForChild("ShatterColors"));
    u4 = require(script.Parent.Parent:WaitForChild("Gameplay"):WaitForChild("TitlePlate"));
    u6 = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Skins"));
    local success, result = pcall(function() -- Line: 107
        local Core = script.Parent.Parent:FindFirstChild("Core");

        if Core then
            Core = Core:FindFirstChild("Device");
        end;

        if Core then
            Core = require(Core);
        end;

        return Core;
    end);

    if not success or type(result) ~= "table" then
        result = nil;
    end;

    u5 = result;
end;

local u8 = {};
local u9 = {
    LookOutfitRainbow = "Rainbow",
    KitSanta = "Santa",
    KitElf = "Elf",
    KitGrinch = "Grinch",
    KitIce = "Ice",
    KitSnow = "Snow",
    KitRudolph = "Rudolph",
    KitFleur = "Fleur",
    KitSombre = "Sombre",
    KitCandyCane = "CandyCane",
    KitFestive = "Festive",
    KitShattered = "Shattered"
};
u8.Tone = u9;
local u10 = { "Suit", "Dress", "Suit", "Dress" };
local u11 = { 0.24434609527920614, 0.10471975511965978, -0.10471975511965978, -0.24434609527920614 };
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(255, 244, 214);
local Color3_fromRGB_ret2 = Color3.fromRGB(233, 196, 106);

function u8.Products() -- Line: 141
    -- upvalues: Products (copy), RunService (copy)
    local v12 = Products.TestHere(RunService:IsStudio());
    local v13 = {};

    for _, v in Products.Kits or {} do
        local v14 = Products.ByKey[v];

        if v14 and Products.KitShown(v, v12) then
            table.insert(v13, v14);
        end;
    end;

    return v13;
end;

function u8.Sticker(p15) -- Line: 155
    local v16;

    if type(p15) == "table" then
        v16 = p15.Season ~= nil and true or p15.Limited == true;
    else
        v16 = false;
    end;

    return v16;
end;

function u8.CostWords(p17, p18) -- Line: 162
    if type(p17) == "table" and p17.Id == 0 then
        return not p18 and "Coming soon" or ((p17.Price or 0) == 0 and "Not priced" or nil);
    end;

    return nil;
end;

u8.GRID = {
    Cols = 5,
    Pad = 12,
    STICKER = 139,
    TileMin = 190,
    TileMax = 250
};

function u8.Grid(u19, p20) -- Line: 178
    -- upvalues: u8 (copy)
    local GRID = u8.GRID;
    local math_max_ret = math.max(1, p20);
    local u21 = u19 >= 640 and 10 or 8;

    local function tileW(p22) -- Line: 182
        -- upvalues: u19 (copy), GRID (copy), u21 (copy)
        return math.floor((u19 - 2 * GRID.Pad - (p22 - 1) * u21) / p22);
    end;

    local math_min_ret = math.min(GRID.Cols, math_max_ret);

    while math_min_ret > 2 and math.floor((u19 - 2 * GRID.Pad - (math_min_ret - 1) * u21) / math_min_ret) + u21 < GRID.STICKER do
        math_min_ret = math_min_ret - 1;
    end;

    local math_ceil_ret = math.ceil(math_max_ret / math_min_ret);
    local math_ceil_ret2 = math.ceil(math_max_ret / math_ceil_ret);

    return math_ceil_ret2, math_ceil_ret, math.floor((u19 - 2 * GRID.Pad - (math_ceil_ret2 - 1) * u21) / math_ceil_ret2), u21;
end;

function u8.TileH(p23, p24, p25, p26, p27) -- Line: 195
    -- upvalues: u8 (copy)
    local GRID = u8.GRID;

    if p23 ~= 1 then
        local math_min_ret = math.min(p24 * 1.7, (p25 - 2 * GRID.Pad - p26) / 2 - p27);
        local math_clamp_ret = math.clamp(math_min_ret, GRID.TileMin, GRID.TileMax);

        return math.floor(math_clamp_ret);
    end;

    local math_clamp_ret = math.clamp(p25 * 0.7, 190, 340);
    local math_floor_ret = math.floor(math_clamp_ret);
    local math_floor_ret2 = math.floor(p24 * 2.4);
    local math_min_ret = math.min(math_floor_ret, math_floor_ret2);

    return math.max(190, math_min_ret);
end;

u8.BANNER = {
    Pad = 12,
    Inset = 6,
    Gap = 6,
    Max = 290,
    Min = 140,
    Upright = 572
};

function u8.Banner(p28, p29, p30) -- Line: 209
    -- upvalues: u8 (copy)
    local BANNER = u8.BANNER;
    local v31 = p28 - 2 * BANNER.Pad;
    local v32 = {
        W = v31,
        Upright = v31 < BANNER.Upright,
        BtnH = math.max(50, p30 or 0)
    };

    if v32.Upright then
        v32.Cols = 2;
        v32.PanelW = math.floor((v31 - 2 * BANNER.Inset - BANNER.Gap) / 2);
        local math_clamp_ret = math.clamp(v32.PanelW * 0.85, 110, 200);
        v32.PanelH = math.floor(math_clamp_ret);
        v32.BtnW = math.floor(v31 * 0.45);
        v32.PriceW = v31 - v32.BtnW - 18 - 12 - 12;
        v32.LeftW = v31 - 36;
        v32.SubH = v32.LeftW < 300 and 44 or 24;
        v32.Bar = 40 + v32.SubH + 8 + math.max(56, v32.BtnH) + 10;
        v32.H = BANNER.Inset + 2 * v32.PanelH + BANNER.Gap + v32.Bar;

        return v32;
    end;

    local math_clamp_ret = math.clamp(p29 - 26 - (p29 >= 340 and 48 or 0), BANNER.Min, BANNER.Max);
    v32.H = math.floor(math_clamp_ret);
    v32.Bar = v32.H >= 250 and 72 or math.max(60, v32.BtnH + 6);
    v32.Cols = 4;
    v32.PanelW = math.floor((v31 - 2 * BANNER.Inset - 3 * BANNER.Gap) / 4);
    v32.PanelH = v32.H - v32.Bar - BANNER.Inset;
    local math_clamp_ret2 = math.clamp(v31 * 0.18, 110, 200);
    v32.BtnW = math.floor(math_clamp_ret2);
    v32.PriceW = v31 >= 800 and 210 or 132;
    v32.LeftW = v31 - 18 - 12 - v32.PriceW - 18 - v32.BtnW - 12;
    v32.SubH = 22;

    return v32;
end;

function u8.On() -- Line: 238
    -- upvalues: u8 (copy)
    return #u8.Products() > 0;
end;

function u8.FxPace(p33, p34, p35) -- Line: 247
    return p33 and p34 and (p35 and "Slow" or "Live") or "Hold";
end;

local u36 = {};
u8.Plan = u36;
u36.LEAN_MS = 6;
u36.GAP_MAX = 8;
u36.RETRY = 1.5;
u36.BUSY_MAX = 5;
u36.QUIET_FOR = 4;
u36.WAITS = {
    Built = 0,
    Gap = 0,
    Busy = 0.1,
    Retry = 0.25,
    Quiet = 1
};

function u36.Fav(p37, p38) -- Line: 297
    return tostring(p37) .. "|" .. tostring(p38);
end;

function u36.Key(p39, p40, p41) -- Line: 301
    return tostring(p39) .. "|" .. tostring(p40) .. "|" .. tostring(p41);
end;

function u36.Want(p42, p43, p44, p45) -- Line: 305
    -- upvalues: u36 (copy)
    return u36.Key(p42[p43] or p43, p44, p45);
end;

function u36.Learn(p46, p47, p48, p49, p50) -- Line: 309
    -- upvalues: u36 (copy)
    local v51 = u36.Fav(p48.Chair, p48.Instrument);
    p46[p47] = v51;

    return u36.Key(v51, p49, p50);
end;

function u36.Needs(p52, p53) -- Line: 315
    local v54;

    if p52.Key == p53 or p52.NextKey == p53 then
        v54 = false;
    else
        v54 = p52.TryKey ~= p53 and true or (p52.Tries or 0) < 3;
    end;

    return v54;
end;

function u36.Mode(p55) -- Line: 319
    if p55.Low or not p55.Character then
        return nil;
    end;

    return p55.Open and (p55.Near and not p55.Covered) and "Seen" or (not p55.Primed and (p55.Quiet and "First" or "Wait") or nil);
end;

function u36.OnView(p56, p57, p58, p59) -- Line: 332
    local v60;

    if p58 < p56 + p57 then
        v60 = p56 < p58 + p59;
    else
        v60 = false;
    end;

    return v60;
end;

function u36.Order(p61, p62) -- Line: 336
    local v63 = {};
    local v64 = {};

    for i = 1, p61 do
        local v65;

        if p62[i] then
            table.insert(v63, i);
            v65 = i;
        else
            table.insert(v64, i);
            v65 = i;
        end;
    end;

    for _, v in v64 do
        table.insert(v63, v);
    end;

    return v63;
end;

function u36.Pick(p66, p67, p68, p69) -- Line: 351
    for _, v in p66 do
        if p67[v] and (p68[v] == nil or p68[v] <= p69) then
            return v;
        end;
    end;

    return nil;
end;

function u36.Gap(p70, p71) -- Line: 360
    -- upvalues: u36 (copy)
    if not p71 then
        return 1;
    end;

    local v72 = (tonumber(p70) or 0) / u36.LEAN_MS;
    local math_ceil_ret = math.ceil(v72);

    return math.clamp(math_ceil_ret, 1, u36.GAP_MAX);
end;

function u36.new(u73) -- Line: 367
    -- upvalues: u36 (copy)
    local u74 = {
        Primed = false,
        Builds = 0,
        Gap = 0,
        Last = nil,
        LastAt = 0,
        LoudAt = nil,
        RetryAt = {}
    };

    function u74.Reset() -- Line: 369
        -- upvalues: u74 (copy)
        u74.Gap = 0;
        u74.RetryAt = {};
        u74.Last = nil;
        u74.LastAt = 0;
    end;

    function u74.Mode() -- Line: 372
        -- upvalues: u73 (copy), u74 (copy), u36 (ref)
        local v75 = u73.state();
        v75.Primed = u74.Primed;

        return u36.Mode(v75);
    end;

    function u74.Loud(p76) -- Line: 377
        -- upvalues: u74 (copy)
        u74.LoudAt = p76;
    end;

    function u74.Step(p77) -- Line: 380
        -- upvalues: u74 (copy), u36 (ref), u73 (copy)
        local v78 = u74.Mode();

        if v78 == "Seen" then
            u74.Primed = true;
        end;

        if v78 == nil then
            return "Stop";
        end;

        if v78 == "Wait" then
            u74.LoudAt = p77;

            return "Quiet";
        end;

        if v78 == "First" and (u74.LoudAt ~= nil and p77 - u74.LoudAt < u36.QUIET_FOR) then
            return "Quiet";
        end;

        if v78 == "First" and (u74.Last ~= nil and (u73.busy(u74.Last) and p77 - u74.LastAt < u36.BUSY_MAX)) then
            return "Busy";
        end;

        if u74.Gap > 0 then
            local v79 = u74;
            v79.Gap = v79.Gap - 1;

            return "Gap";
        end;

        local v80 = u73.want();
        local v81 = u73.count();
        local v82 = {};
        local v83 = false;
        local v84 = {};

        for i = 1, v81 do
            v82[i] = u73.needs(i, v80) == true;
            v83 = v83 or v82[i];
            local v85;

            if v78 == "Seen" then
                v85 = u73.onView(i) == true;
            else
                v85 = false;
            end;

            v84[i] = v85;
            local _ = i;
        end;

        local v86 = u36.Pick(u36.Order(v81, v84), v82, u74.RetryAt, p77);

        if v86 == nil then
            if v83 then
                return "Retry";
            end;

            if v78 == "First" then
                u74.Primed = true;
            end;

            return "Done";
        end;

        local v87 = u73.clock();
        local v88 = u73.build(v86, v80) == true;
        local v89 = (u73.clock() - v87) * 1000;
        local v90 = u74;
        v90.Builds = v90.Builds + 1;
        u74.Last = v86;
        u74.LastAt = p77;
        local v91;

        if v88 then
            v91 = nil;
        else
            v91 = p77 + u36.RETRY;
        end;

        u74.RetryAt[v86] = v91;
        u74.Gap = u36.Gap(v89, u73.lean) - 1;

        return "Built", v86;
    end;

    return u74;
end;

function u8.new(u92, u93, p94, u95) -- Line: 434
    -- upvalues: deps (copy), UserInputService (copy), u2 (ref), u8 (copy), u9 (copy), KitOwned (copy), Color3_new_ret (copy), Season (copy), Color3_fromRGB_ret2 (copy), ReplicatedStorage (copy), StockView (copy), u3 (ref), u7 (ref), Color3_fromRGB_ret (copy), u10 (copy), u11 (copy), u4 (ref), Players (copy), u5 (ref), RunService (copy), u1 (ref), u36 (copy), u6 (ref), Products (copy)
    deps();
    local Kit = u92.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local TouchEnabled = UserInputService.TouchEnabled;
    u2.Attach(u92, u93);
    local u96 = {};
    local u97 = {
        Open = false,
        Near = true,
        Live = false,
        TagRoom = 0,
        BannerH = 150,
        Clock = 0,
        Gen = 0,
        Warm = 0,
        Soon = 0,
        Waiting = false,
        Buttons = {},
        Tiles = {},
        Shots = {},
        Shows = {}
    };

    for _, v in u8.Products() do
        table.insert(u96, u2.KitOf(v, u9[v.Key] or "Passes", u8.Sticker(v)));
    end;

    local function hasPass(p98) -- Line: 456
        -- upvalues: u93 (copy)
        local v99;

        if type(u93.State) == "table" and type(u93.State.HasPass) == "function" then
            v99 = u93.State.HasPass(p98) == true;
        else
            v99 = false;
        end;

        return v99;
    end;

    local function owned(p100) -- Line: 459
        -- upvalues: KitOwned (ref), u95 (copy), hasPass (copy)
        return KitOwned.All(u95.profile(), p100.Product.Bundle.Looks, hasPass);
    end;

    local u101 = new("Frame", {
        Name = "Kits",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 7,
        Size = UDim2.new(1, 0, 0, 300),
        Parent = p94
    });
    u97.Frame = u101;
    local v102 = {
        Name = "Face",
        BorderSizePixel = 0,
        ZIndex = 8,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_new_ret,
        Parent = u101
    };
    local v103 = {};
    local v104 = Kit.corner(Theme.Radius.Large);
    local v105 = new("UIScale", {
        Name = "Lift",
        Scale = 1
    });
    local v106 = {
        Rotation = 25
    };
    local v107;

    if Season.Xmas then
        v107 = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 44, 30)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(20, 16, 26)), ColorSequenceKeypoint.new(1, Color3.fromRGB(64, 12, 22)) });
    else
        v107 = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 22, 78)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(18, 14, 32)), ColorSequenceKeypoint.new(1, Color3.fromRGB(62, 16, 58)) });
    end;

    v106.Color = v107;
    v103[1], v103[2], v103[3] = v104, v105, new("UIGradient", v106);
    local u108 = new("Frame", v102, v103);
    new("UIStroke", {
        Thickness = 2.5,
        Color = Color3_fromRGB_ret2,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = u108
    });
    new("Frame", {
        Name = "Hairline",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Position = UDim2.fromOffset(6, 6),
        Size = UDim2.new(1, -12, 1, -12),
        Parent = u108
    }, { Kit.corner(Theme.Radius.Medium), new("UIStroke", {
            Thickness = 1,
            Transparency = 0.6,
            Color = Color3_fromRGB_ret2,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        }) });
    local u109 = nil;

    local function watchStock(p110) -- Line: 484
        -- upvalues: ReplicatedStorage (ref), StockView (ref), u97 (copy)
        if p110.Product.Supply then
            ReplicatedStorage.JBS:GetAttributeChangedSignal(StockView.Attribute(p110.Key)):Connect(function() -- Line: 486
                -- upvalues: u97 (ref)
                if u97.Open then
                    u97.Refresh();
                end;
            end);
        end;
    end;

    local function banner(p111, u112) -- Line: 495
        -- upvalues: new (copy), u108 (copy), Kit (copy), Theme (copy), u3 (ref), u7 (ref), Color3_new_ret (ref), Color3_fromRGB_ret (ref), u109 (ref), u2 (ref), u10 (ref), u11 (ref), u97 (copy), ReplicatedStorage (ref), StockView (ref)
        local v113 = new("Frame", {
            BorderSizePixel = 0,
            ZIndex = 9,
            Name = "Kit_" .. u112.Key,
            BackgroundColor3 = Color3.fromRGB(12, 8, 14),
            Parent = u108
        }, { Kit.corner(Theme.Radius.Medium) });
        local u114 = new("UIStroke", {
            Thickness = 2,
            Color = u3.Palette[u112.Tone].Edge,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = v113
        });
        local u115 = {
            Banner = true,
            Kit = u112,
            Frame = v113,
            Panels = {}
        };

        local function lift(p116) -- Line: 499
            -- upvalues: Kit (ref), u114 (copy), Theme (ref)
            Kit.tween(u114, Theme.Motion.Quick, {
                Thickness = p116 and 3 or 2
            });
        end;

        function u115.Lift(p117) -- Line: 502
            -- upvalues: Kit (ref), u114 (copy), Theme (ref), u115 (copy)
            Kit.tween(u114, Theme.Motion.Quick, {
                Thickness = p117 and 3 or 2
            });

            for _, v in u115.Panels do
                v.Edge.Transparency = 1;
            end;
        end;

        for i, v in u7.List do
            local v118 = u7.Of(v);
            local v119 = new("Frame", {
                BorderSizePixel = 0,
                ClipsDescendants = true,
                ZIndex = 10,
                Name = "Color_" .. v,
                BackgroundColor3 = Color3_new_ret,
                Parent = v113
            }, { Kit.corner(UDim.new(0, 8)), new("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new(v118.Top, v118.Low)
                }) });
            local u120 = new("UIStroke", {
                Thickness = 2,
                Transparency = 1,
                Color = Color3_fromRGB_ret,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = v119
            });
            local v121 = new("Frame", {
                Name = "Glow",
                BorderSizePixel = 0,
                BackgroundTransparency = 0.84,
                ZIndex = 10,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.45),
                BackgroundColor3 = v118.Bright,
                Parent = v119
            }, { Kit.corner(Theme.Radius.Pill) });
            local v122 = new("Frame", {
                Name = "View",
                BackgroundTransparency = 1,
                ZIndex = 11,
                Size = UDim2.fromScale(1, 1),
                Parent = v119
            });
            local v123 = new("Frame", {
                Name = "Emblem",
                BackgroundTransparency = 1,
                ZIndex = 11,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.42),
                Size = UDim2.fromScale(0.7, 0.7),
                Visible = Kit.LowGraphics(),
                Parent = v122
            }, { new("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }) });
            u3.lookIcon("Outfit", u7.Tone(v), v123);
            local v124 = new("Frame", {
                Name = "Tag",
                BorderSizePixel = 0,
                BackgroundTransparency = 0.2,
                ZIndex = 13,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.new(0.5, 0, 1, -8),
                BackgroundColor3 = Color3.fromRGB(8, 8, 12),
                Parent = v119
            }, { Kit.corner(Theme.Radius.Pill) });
            local v125 = new("Frame", {
                Name = "GemAt",
                BackgroundTransparency = 1,
                ZIndex = 14,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Parent = v124
            });
            local v126 = Kit.text({
                Name = "ColorName",
                Font = "BodyBold",
                Size = 17,
                Z = 14,
                Wrap = false,
                Text = v,
                Dim = UDim2.new(0, 60, 1, 0),
                Color = Color3_fromRGB_ret,
                Parent = v124
            });
            local v127 = new("TextButton", {
                Name = "Hit",
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                Selectable = false,
                ZIndex = 15,
                Size = UDim2.fromScale(1, 1),
                Parent = v119
            });
            v127.Activated:Connect(function() -- Line: 524
                -- upvalues: Kit (ref), u109 (ref), u112 (copy), v (copy)
                Kit.sound("Click");
                u109(u112, v);
            end);
            v127.MouseEnter:Connect(function() -- Line: 528
                -- upvalues: u2 (ref), u120 (copy)
                if not u2.IsOpen() then
                    u120.Transparency = 0;
                end;
            end);
            v127.MouseLeave:Connect(function() -- Line: 533
                -- upvalues: u120 (copy)
                u120.Transparency = 1;
            end);
            table.insert(u97.Shots, {
                Tries = 0,
                Kit = u112,
                Color = v,
                Look = u112.Colors[v].Looks.Outfit,
                Cut = u10[i] or "Suit",
                Rest = u11[i] or 0,
                Frame = v119,
                View = v122,
                Emblem = v123,
                Phase = i * 0.8
            });
            u115.Panels[i] = {
                Color = v,
                Frame = v119,
                Edge = u120,
                Glow = v121,
                Tag = v124,
                Gem = v125,
                Word = v126
            };
        end;

        u115.Name = Kit.text({
            Name = "KitName",
            Font = "Display",
            Size = 34,
            Z = 12,
            Wrap = false,
            Text = string.upper(u112.Name),
            Dim = UDim2.fromOffset(300, 38),
            Color = Color3_fromRGB_ret,
            Parent = v113
        });
        u115.Sub = Kit.text({
            Name = "Sub",
            Font = "BodyBold",
            Size = 17,
            Z = 12,
            Wrap = false,
            Text = string.format("%d colors in one purchase! Limited to %d copies.", #u7.List, u112.Product.Supply or 0),
            Dim = UDim2.fromOffset(300, 22),
            Color = Color3_fromRGB_ret,
            Parent = v113
        });
        u115.Price = Kit.text({
            Name = "Price",
            Text = "",
            Font = "Display",
            Size = 28,
            Z = 12,
            Wrap = false,
            Dim = UDim2.fromOffset(200, 34),
            X = Enum.TextXAlignment.Right,
            Color = Color3_fromRGB_ret,
            Parent = v113
        });
        u115.Left = Kit.text({
            Name = "Left",
            Text = "",
            Font = "BodyBold",
            Size = 17,
            Z = 12,
            Wrap = false,
            Dim = UDim2.fromOffset(200, 22),
            X = Enum.TextXAlignment.Right,
            Color = Color3_fromRGB_ret,
            Parent = v113
        });
        Kit.scaleDown(u115.Name, 20);
        Kit.scaleDown(u115.Sub, 13);
        Kit.scaleDown(u115.Price, 16);
        Kit.scaleDown(u115.Left, 13);
        u115.Sticker = u3.bestValue(v113, 16, "NEW!", 14);
        u115.Button = Kit.button({
            Text = "View",
            Style = "Gold",
            TextSize = 20,
            Z = 13,
            Name = "View_" .. u112.Key,
            Size = UDim2.fromOffset(200, 50),
            Parent = v113,

            OnClick = function() -- Line: 550, Name: OnClick
                -- upvalues: u109 (ref), u112 (copy)
                u109(u112);
            end
        });
        u115.Button.SelectionGained:Connect(function() -- Line: 553
            -- upvalues: Kit (ref), u114 (copy), Theme (ref)
            Kit.tween(u114, Theme.Motion.Quick, {
                Thickness = 3
            });
        end);
        u115.Button.SelectionLost:Connect(function() -- Line: 556
            -- upvalues: Kit (ref), u114 (copy), Theme (ref)
            Kit.tween(u114, Theme.Motion.Quick, {
                Thickness = 2
            });
        end);

        if u112.Product.Supply then
            ReplicatedStorage.JBS:GetAttributeChangedSignal(StockView.Attribute(u112.Key)):Connect(function() -- Line: 486
                -- upvalues: u97 (ref)
                if u97.Open then
                    u97.Refresh();
                end;
            end);
        end;

        local Tiles = u97.Tiles;
        u97.Buttons[p111] = u115.Button;
        Tiles[p111] = u115;
    end;

    for i, v in u96 do
        if v.Colors then
            banner(i, v);
        else
            local v128 = u3.Palette[v.Tone] or u3.Palette.Passes;
            local u129 = new("Frame", {
                BorderSizePixel = 0,
                ZIndex = 9,
                Name = "Kit_" .. v.Key,
                BackgroundColor3 = Color3_new_ret,
                Parent = u108
            }, { Kit.corner(Theme.Radius.Medium), new("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new(v128.Top, v128.Low)
                }), new("UIScale", {
                    Name = "Lift",
                    Scale = 1
                }) });
            local u130 = new("UIStroke", {
                Thickness = 1.5,
                Transparency = 0.15,
                Color = v128.Edge,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = u129
            });
            local v131 = new("Frame", {
                Name = "Glow",
                BorderSizePixel = 0,
                BackgroundTransparency = 0.86,
                ZIndex = 9,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.42),
                Size = UDim2.fromScale(0.9, 0.9),
                BackgroundColor3 = v128.Ray,
                Parent = u129
            }, { Kit.corner(Theme.Radius.Pill), new("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }) });
            local v132 = new("Frame", {
                Name = "View",
                BackgroundTransparency = 1,
                ZIndex = 10,
                Parent = u129
            });
            local v133 = new("Frame", {
                Name = "Emblem",
                BackgroundTransparency = 1,
                ZIndex = 10,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.56),
                Size = UDim2.fromScale(0.8, 0.8),
                Visible = Kit.LowGraphics(),
                Parent = v132
            }, { new("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }) });
            u3.lookIcon("Outfit", v.Tone, v133);
            local v134 = new("TextButton", {
                Name = "Hit",
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                Selectable = false,
                ZIndex = 11,
                Size = UDim2.fromScale(1, 1),
                Parent = u129
            });
            local v135;

            if v.Looks.Title then
                v135 = u4.Build(u129, v.Looks.Title.Name, {
                    Name = "Title",
                    ZIndex = 12,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.new(0.5, 0, 0, 10)
                });
            else
                v135 = nil;
            end;

            local v136 = Kit.text({
                Name = "KitName",
                Font = "Display",
                Size = 26,
                Z = 12,
                Wrap = false,
                Text = string.upper(v.Name),
                Dim = UDim2.fromOffset(100, 28),
                X = Enum.TextXAlignment.Center,
                Color = Color3_fromRGB_ret,
                Parent = u129
            });
            v136.TextStrokeColor3 = Color3.new(0, 0, 0);
            v136.TextStrokeTransparency = 0.5;
            Kit.scaleDown(v136, 14);
            local v137 = Kit.text({
                Name = "Owned",
                Text = "✓ Owned",
                Font = "BodyBold",
                Size = 14,
                Z = 12,
                Wrap = false,
                Dim = UDim2.fromOffset(90, 20),
                Pos = UDim2.fromOffset(8, 6),
                Color = Color3_fromRGB_ret,
                Parent = u129
            });
            v137.Visible = false;
            local v138;

            if v.Product.Supply then
                v138 = Kit.text({
                    Name = "Edition",
                    Font = "Display",
                    Size = 22,
                    Z = 12,
                    Wrap = false,
                    Text = StockView.Edition(v.Product),
                    Dim = UDim2.fromOffset(120, 24),
                    Pos = UDim2.fromOffset(10, 8),
                    Color = Color3_fromRGB_ret,
                    Parent = u129
                });
                v138.TextStrokeColor3 = Color3.new(0, 0, 0);
                v138.TextStrokeTransparency = 0.5;

                if v.Product.Supply then
                    ReplicatedStorage.JBS:GetAttributeChangedSignal(StockView.Attribute(v.Key)):Connect(function() -- Line: 486
                        -- upvalues: u97 (copy)
                        if u97.Open then
                            u97.Refresh();
                        end;
                    end);
                end;
            else
                v138 = nil;
            end;

            local v139;

            if v.New then
                v139 = u3.bestValue(u129, 13, "NEW!", 12);
            else
                v139 = u3.limitedSticker(u129, 13, {
                    Size = 12
                });
            end;

            local v140 = {
                Name = "Cost",
                BorderSizePixel = 0,
                BackgroundTransparency = 0.25,
                ZIndex = 12,
                AnchorPoint = Vector2.new(0.5, 1),
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromOffset(0, 26),
                BackgroundColor3 = Color3.fromRGB(8, 10, 14),
                Parent = u129
            };
            local v141 = {};
            local v142;

            if v.Product.Supply then
                v142 = Theme.Radius.Medium;
            else
                v142 = Theme.Radius.Pill;
            end;

            v141[1], v141[2], v141[3], v141[4] = Kit.corner(v142), new("UIStroke", {
    Thickness = 1,
    Transparency = 0.35,
    Color = v128.Edge,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
}), Kit.pad(0, 10, 0, v.Product.Kind == "JazzCash" and 6 or 10), Kit.list(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center);
            local v143 = new("Frame", v140, v141);

            if v.Product.Kind == "JazzCash" then
                Kit.icon("coin", v143, 18, 13, "AccentBright").LayoutOrder = 1;
            end;

            local v144 = Kit.text({
                Name = "Price",
                Text = "",
                Font = "BodyBold",
                Size = 15,
                Order = 2,
                Z = 13,
                Wrap = false,
                Dim = UDim2.new(0, 0, 1, 0),
                Auto = Enum.AutomaticSize.X,
                X = Enum.TextXAlignment.Center,
                Color = Color3_fromRGB_ret,
                Parent = v143
            });
            local v145 = Kit.button({
                Text = "View",
                Style = "Gold",
                TextSize = 18,
                Z = 13,
                Name = "View_" .. v.Key,
                Size = UDim2.fromOffset(100, 40),
                Parent = u129,

                OnClick = function() -- Line: 618, Name: OnClick
                    -- upvalues: u109 (ref), v (copy)
                    u109(v);
                end
            });
            v134.Activated:Connect(function() -- Line: 621
                -- upvalues: Kit (copy), u109 (ref), v (copy)
                Kit.sound("Click");
                u109(v);
            end);

            local function u147(p146) -- Line: 625
                -- upvalues: Kit (copy), u129 (copy), Theme (copy), u130 (copy)
                Kit.tween(u129.Lift, Theme.Motion.Quick, {
                    Scale = p146 and 1.03 or 1
                });
                Kit.tween(u130, Theme.Motion.Quick, {
                    Thickness = p146 and 2.5 or 1.5
                });
            end;

            u129.MouseEnter:Connect(function() -- Line: 630
                -- upvalues: u2 (ref), u147 (copy)
                if not u2.IsOpen() then
                    u147(true);
                end;
            end);
            u129.MouseLeave:Connect(function() -- Line: 635
                -- upvalues: u147 (copy)
                u147(false);
            end);
            v145.SelectionGained:Connect(function() -- Line: 638
                -- upvalues: u147 (copy)
                u147(true);
            end);
            v145.SelectionLost:Connect(function() -- Line: 641
                -- upvalues: u147 (copy)
                u147(false);
            end);
            u97.Buttons[i] = v145;
            u97.Tiles[i] = {
                Tries = 0,
                Kit = v,
                Frame = u129,
                View = v132,
                Emblem = v133,
                Glow = v131,
                Plate = v135,
                Name = v136,
                Mine = v137,
                Edition = v138,
                Sticker = v139,
                Cost = v143,
                CostText = v144,
                Button = v145,
                Lift = u147,
                Phase = (i - 1) * 0.5
            };
            table.insert(u97.Shots, u97.Tiles[i]);
        end;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local u148;

    if u5 then
        u148 = u5.Lean == true;
    else
        u148 = TouchEnabled;
    end;

    local u149 = nil;

    local function restOf(p150) -- Line: 657
        return p150.Rest or 0.4363323129985824;
    end;

    local function angleOf(p151) -- Line: 660
        -- upvalues: u97 (copy), u148 (copy)
        local math_sin_ret = math.sin(u97.Clock / 8 * 2 * 3.141592653589793 + p151.Phase);

        if not p151.Color then
            return math_sin_ret * 0.6981317007977318 + 0.4363323129985824;
        end;

        if u148 then
            return p151.Rest;
        end;

        return p151.Rest + math_sin_ret * 0.15707963267948966;
    end;

    local u152 = nil;

    local function turning() -- Line: 668
        -- upvalues: u97 (copy), u2 (ref), Kit (copy), u152 (ref), TouchEnabled (copy), RunService (ref), u148 (copy)
        local v153 = u97.Open and (u97.Near and not u2.IsOpen()) and not Kit.Reduced();
        local v154 = u97.Live and v153;

        if u152 then
            u152();
        end;

        if v154 and not u97.Turner then
            local u155 = TouchEnabled and 3 or 2;
            local u156 = 0;
            u97.Turner = RunService.Heartbeat:Connect(function(p157) -- Line: 679
                -- upvalues: u156 (ref), u97 (ref), u155 (copy), u148 (ref), u152 (ref)
                u156 = u156 + 1;
                local v158 = u97;
                v158.Clock = v158.Clock + p157;

                for i, v in u97.Shots do
                    if (u156 + i) % u155 == 0 and (v.Still and (v.Still.Built and not (u148 and v.Color))) then
                        local Turn = v.Still.Turn;
                        local math_sin_ret = math.sin(u97.Clock / 8 * 2 * 3.141592653589793 + v.Phase);
                        local v159;

                        if v.Color then
                            if u148 then
                                v159 = v.Rest;
                            else
                                v159 = v.Rest + math_sin_ret * 0.15707963267948966;
                            end;
                        else
                            v159 = math_sin_ret * 0.6981317007977318 + 0.4363323129985824;
                        end;

                        Turn(v159);
                    end;
                end;

                if u156 % 30 == 0 and u152 then
                    u152();
                end;
            end);
        elseif not v154 and u97.Turner then
            u97.Turner:Disconnect();
            u97.Turner = nil;
        end;

        local v160 = Kit.Reduced();

        for _, v in u97.Tiles do
            local v161;

            if v153 then
                v161 = v.Sticker.Frame.Visible;
            else
                v161 = v153;
            end;

            v.Sticker.Set(v161);
        end;

        for _, v in u97.Shots do
            if v160 and (v.Still and (v.Still.Built and v.Still.Angle ~= (v.Rest or 0.4363323129985824))) then
                v.Still.Turn(v.Rest or 0.4363323129985824);
            end;
        end;
    end;

    local function drop(p162) -- Line: 708
        p162.OnReady = nil;
        pcall(p162.Clear);
        p162.Frame:Destroy();
    end;

    local function drawn(p163) -- Line: 714
        -- upvalues: Kit (copy)
        local Emblem = p163.Emblem;
        local v164 = Kit.LowGraphics();

        if not v164 then
            if p163.Still == nil and p163.Next == nil then
                v164 = p163.Tries >= 3;
            else
                v164 = false;
            end;
        end;

        Emblem.Visible = v164;
    end;

    local function clearViews() -- Line: 718
        -- upvalues: u97 (copy), u149 (ref), Kit (copy), turning (copy)
        u97.Live = false;
        local v165 = u97;
        v165.Warm = v165.Warm + 1;
        u149.Reset();

        for _, v in u97.Shots do
            if v.Next then
                local Next = v.Next;
                Next.OnReady = nil;
                pcall(Next.Clear);
                Next.Frame:Destroy();
            end;

            if v.Still then
                local Still = v.Still;
                Still.OnReady = nil;
                pcall(Still.Clear);
                Still.Frame:Destroy();
            end;

            v.Still = nil;
            v.Next = nil;
            v.Key = nil;
            v.NextKey = nil;
            v.Tries = 0;
            local Emblem = v.Emblem;
            local v166 = Kit.LowGraphics();

            if not v166 then
                if v.Still == nil and v.Next == nil then
                    v166 = v.Tries >= 3;
                else
                    v166 = false;
                end;
            end;

            Emblem.Visible = v166;
        end;

        turning();
    end;

    local function wanted() -- Line: 739
        -- upvalues: u1 (ref), u95 (copy), u93 (copy), u36 (ref), u97 (copy)
        local v167, v168 = u1.Favourite(u95.profile(), u93.State);
        local v169 = u36.Fav(v167, v168);
        local v170 = u1.MyCut();

        return {
            Chair = v167,
            Inst = v168,
            Fav = v169,
            Gen = u97.Gen,
            Cut = v170,
            Key = u36.Want(u97.Shows, v169, u97.Gen, v170)
        };
    end;

    local function keyOf(p171, p172) -- Line: 747
        -- upvalues: u36 (ref)
        if p171.Color then
            return u36.Key(p171.Color, p172.Gen, p171.Cut);
        end;

        return p172.Key;
    end;

    local Needs = u36.Needs;

    local function build(u173, u174) -- Line: 754
        -- upvalues: u3 (ref), u1 (ref), Kit (copy), u36 (ref), u97 (copy), u148 (copy), LocalPlayer (copy)
        if u173.Next then
            local Next = u173.Next;
            Next.OnReady = nil;
            pcall(Next.Clear);
            Next.Frame:Destroy();
            u173.Next = nil;
            u173.NextKey = nil;
        end;

        local v175 = u3.Palette[u173.Kit.Tone] or u3.Palette.Passes;
        local Still = u1.Still;
        local View = u173.View;
        local v176;

        if u173.Color then
            v176 = {
                Z = 11,
                Bust = true,
                Floor = false,
                Ambient = Color3.fromRGB(168, 160, 160),
                LightColor = Color3.fromRGB(255, 240, 226)
            };
        else
            v176 = {
                Z = 10,
                Top = 0.2,
                Floor = v175.Low:Lerp(v175.Top, 0.5)
            };
        end;

        local u177 = Still(Kit, View, v176);
        local v178;

        if u173.Color then
            v178 = u36.Key(u173.Color, u174.Gen, u173.Cut);
        else
            v178 = u174.Key;
        end;

        u173.Next = u177;
        u173.NextKey = v178;

        function u177.OnReady() -- Line: 762
            -- upvalues: u173 (copy), u177 (copy), u174 (copy), u36 (ref), u97 (ref), Kit (ref), u148 (ref)
            if u173.Next ~= u177 then
                return;
            end;

            local v179 = u173;
            local v180 = u174;
            local v181;

            if v179.Color then
                v181 = u36.Key(v179.Color, v180.Gen, v179.Cut);
            else
                v181 = v180.Key;
            end;

            if u177.Seat then
                v181 = u36.Learn(u97.Shows, u174.Fav, u177.Seat, u174.Gen, u177.Cut or u174.Cut);
            end;

            local Still2 = u173.Still;
            u173.Still = u177;
            u173.Key = v181;
            u173.Next = nil;
            u173.NextKey = nil;
            local Turn = u177.Turn;
            local v182;

            if Kit.Reduced() then
                v182 = u173.Rest or 0.4363323129985824;
            else
                local v183 = u173;
                local math_sin_ret = math.sin(u97.Clock / 8 * 2 * 3.141592653589793 + v183.Phase);

                if v183.Color then
                    if u148 then
                        v182 = v183.Rest;
                    else
                        v182 = v183.Rest + math_sin_ret * 0.15707963267948966;
                    end;
                else
                    v182 = math_sin_ret * 0.6981317007977318 + 0.4363323129985824;
                end;
            end;

            Turn(v182);

            if Still2 then
                Still2.OnReady = nil;
                pcall(Still2.Clear);
                Still2.Frame:Destroy();
            end;

            local v184 = u173;
            local Emblem = v184.Emblem;
            local v185 = Kit.LowGraphics();

            if not v185 then
                if v184.Still == nil and v184.Next == nil then
                    v185 = v184.Tries >= 3;
                else
                    v185 = false;
                end;
            end;

            Emblem.Visible = v185;
        end;

        if LocalPlayer.Character then
            u173.Tries = u173.Tries + 1;
        end;

        local Looks = u173.Kit.Looks;
        local v186, v187;

        if u173.Color then
            v186, v187 = pcall(u177.Show, u173.Look, nil, u173.Cut);
        else
            v186, v187 = pcall(u177.Show, Looks.Outfit, {
                Chair = u174.Chair,
                Instrument = u174.Inst,
                Finish = Looks.Finish,
                Stand = Looks.Stand
            });
        end;

        if not v186 then
            warn("[JBS UI] shop kit view: " .. tostring(v187));
        end;

        if not (v186 and v187) and u173.Next == u177 then
            u173.Next = nil;
            u173.NextKey = nil;
            u177.OnReady = nil;
            pcall(u177.Clear);
            u177.Frame:Destroy();
        end;

        local Emblem = u173.Emblem;
        local v188 = Kit.LowGraphics();

        if not v188 then
            if u173.Still == nil and u173.Next == nil then
                v188 = u173.Tries >= 3;
            else
                v188 = false;
            end;
        end;

        Emblem.Visible = v188;
    end;

    local function seen() -- Line: 799
        -- upvalues: u97 (copy), u2 (ref)
        local v189 = u97.Open and u97.Near and not u2.IsOpen();

        return v189;
    end;

    local function quiet() -- Line: 805
        -- upvalues: u93 (copy)
        local State = u93.State;
        local success, result = pcall(function() -- Line: 807
            -- upvalues: State (copy)
            local v190;

            if type(State.Session) == "function" then
                v190 = State.Session() ~= nil;
            else
                v190 = false;
            end;

            local v191;

            if type(State.MyState) == "function" then
                v191 = State.MyState() == "Practice";
            else
                v191 = false;
            end;

            return not v190 and not v191;
        end);

        if success then
            success = result == true;
        end;

        return success;
    end;

    local function onView(p192) -- Line: 815
        -- upvalues: u97 (copy), u101 (copy), u36 (ref)
        local Page = u97.Page;

        if Page == nil or Page.Parent == nil then
            Page = u101:FindFirstAncestorWhichIsA("ScrollingFrame");
            u97.Page = Page;
        end;

        if not Page then
            return true;
        end;

        local Frame = u97.Shots[p192].Frame;

        return u36.OnView(Frame.AbsolutePosition.Y, Frame.AbsoluteSize.Y, Page.AbsolutePosition.Y, Page.AbsoluteSize.Y);
    end;

    u152 = function() -- Line: 829
        -- upvalues: u97 (copy), u2 (ref), u8 (ref), onView (copy), u148 (copy), u6 (ref)
        local v193 = u97.Open and u97.Near and not u2.IsOpen();

        for i, v in u97.Shots do
            local FxPace = u8.FxPace;
            local v194;

            if v193 then
                v194 = onView(i);
            else
                v194 = v193;
            end;

            local v195 = FxPace(v193, v194, u148);

            if v.Pace ~= v195 then
                v.Pace = v195;
                u6.Pace(v.View, v195);
            end;
        end;
    end;

    u152();
    u149 = u36.new({
        state = function() -- Line: 846, Name: state
            -- upvalues: u97 (copy), u2 (ref), Kit (copy), LocalPlayer (copy), u93 (copy)
            local v196 = {
                Open = u97.Open,
                Near = u97.Near,
                Covered = u2.IsOpen(),
                Low = Kit.LowGraphics(),
                Character = LocalPlayer.Character ~= nil
            };
            local State = u93.State;
            local success, result = pcall(function() -- Line: 807
                -- upvalues: State (copy)
                local v197;

                if type(State.Session) == "function" then
                    v197 = State.Session() ~= nil;
                else
                    v197 = false;
                end;

                local v198;

                if type(State.MyState) == "function" then
                    v198 = State.MyState() == "Practice";
                else
                    v198 = false;
                end;

                return not v197 and not v198;
            end);

            if success then
                success = result == true;
            end;

            v196.Quiet = success;

            return v196;
        end,

        want = wanted,

        count = function() -- Line: 850, Name: count
            -- upvalues: u97 (copy)
            return #u97.Shots;
        end,

        needs = function(p199, p200) -- Line: 853, Name: needs
            -- upvalues: u97 (copy), u36 (ref), Needs (copy)
            local v201 = u97.Shots[p199];
            local v202;

            if v201.Color then
                v202 = u36.Key(v201.Color, p200.Gen, v201.Cut);
            else
                v202 = p200.Key;
            end;

            if v201.TryKey ~= v202 then
                v201.TryKey = v202;
                v201.Tries = 0;
            end;

            return Needs(v201, v202);
        end,

        onView = onView,

        busy = function(p203) -- Line: 862, Name: busy
            -- upvalues: u97 (copy)
            return u97.Shots[p203].Next ~= nil;
        end,

        build = function(p204, p205) -- Line: 865, Name: build
            -- upvalues: u97 (copy), turning (copy), build (copy)
            local v206 = u97.Shots[p204];

            if not u97.Live then
                u97.Live = true;
                turning();
            end;

            local Still = v206.Still;
            local success, result = pcall(build, v206, p205);

            if not success then
                warn("[JBS UI] shop kit view: " .. tostring(result));
            end;

            return v206.Next ~= nil and true or v206.Still ~= Still;
        end,

        clock = os.clock,
        lean = u148
    });

    local function pump(p207) -- Line: 883
        -- upvalues: u97 (copy), u149 (ref), u36 (ref)
        local v208 = u97;
        v208.Warm = v208.Warm + 1;
        local Warm = u97.Warm;
        task.delay(p207 or 0, function() -- Line: 886
            -- upvalues: u97 (ref), Warm (copy), u149 (ref), u36 (ref)
            while u97.Warm == Warm do
                local success, result = pcall(u149.Step, os.clock());

                if not success then
                    warn("[JBS UI] shop kit view: " .. tostring(result));

                    return;
                end;

                if result == "Stop" or result == "Done" then
                    return;
                end;

                task.wait(u36.WAITS[result] or 0);
            end;
        end);
    end;

    local function update() -- Line: 900
        -- upvalues: Kit (copy), clearViews (copy), u97 (copy), turning (copy), u2 (ref), Theme (copy), u149 (ref), u36 (ref)
        if Kit.LowGraphics() then
            clearViews();

            return;
        end;

        for _, v in u97.Shots do
            local Emblem = v.Emblem;
            local v209 = Kit.LowGraphics();

            if not v209 then
                if v.Still == nil and v.Next == nil then
                    v209 = v.Tries >= 3;
                else
                    v209 = false;
                end;
            end;

            Emblem.Visible = v209;
        end;

        turning();
        local v210 = u97.Open and u97.Near and not u2.IsOpen();

        if v210 then
            local v211 = Theme.Motion.Open * 0.8;
            local v212 = u97;
            v212.Warm = v212.Warm + 1;
            local Warm = u97.Warm;
            task.delay(v211 or 0, function() -- Line: 886
                -- upvalues: u97 (ref), Warm (copy), u149 (ref), u36 (ref)
                while u97.Warm == Warm do
                    local success, result = pcall(u149.Step, os.clock());

                    if not success then
                        warn("[JBS UI] shop kit view: " .. tostring(result));

                        return;
                    end;

                    if result == "Stop" or result == "Done" then
                        return;
                    end;

                    task.wait(u36.WAITS[result] or 0);
                end;
            end);
        end;
    end;

    u2.OnChange(function() -- Line: 919
        -- upvalues: update (copy)
        update();
    end);

    local function prepared() -- Line: 925
        -- upvalues: LocalPlayer (copy), u93 (copy)
        local Character = LocalPlayer.Character;
        local Settings = u93.Settings;
        local v213;

        if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u93.State.Profile == nil) then
            v213 = false;
        else
            v213 = Settings == nil and true or (Settings.IsLoaded == nil and true or Settings.IsLoaded());
        end;

        return v213;
    end;

    local function soon() -- Line: 932
        -- upvalues: u97 (copy), LocalPlayer (copy), u93 (copy), u149 (ref), u36 (ref)
        local v214 = u97;
        v214.Soon = v214.Soon + 1;
        u97.Waiting = true;
        local Soon = u97.Soon;
        task.delay(4, function() -- Line: 936
            -- upvalues: u97 (ref), Soon (copy), LocalPlayer (ref), u93 (ref), u149 (ref), u36 (ref)
            local os_clock_ret = os.clock();

            while u97.Soon == Soon do
                local Character = LocalPlayer.Character;
                local Settings = u93.Settings;
                local v215;

                if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u93.State.Profile == nil) then
                    v215 = false;
                else
                    v215 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                end;

                if v215 or os.clock() - os_clock_ret >= 30 then
                    break;
                end;

                task.wait(1);
            end;

            if u97.Soon == Soon then
                u97.Waiting = false;
                local v216 = u97;
                v216.Warm = v216.Warm + 1;
                local Warm = u97.Warm;
                task.delay(0, function() -- Line: 886
                    -- upvalues: u97 (ref), Warm (copy), u149 (ref), u36 (ref)
                    while u97.Warm == Warm do
                        local success, result = pcall(u149.Step, os.clock());

                        if not success then
                            warn("[JBS UI] shop kit view: " .. tostring(result));

                            return;
                        end;

                        if result == "Stop" or result == "Done" then
                            return;
                        end;

                        task.wait(u36.WAITS[result] or 0);
                    end;
                end);
            end;
        end);
    end;

    local function wake() -- Line: 951
        -- upvalues: u149 (ref), u97 (copy), LocalPlayer (copy), u93 (copy), u36 (ref)
        if u149.Mode() ~= nil then
            local v217 = u97;
            v217.Soon = v217.Soon + 1;
            u97.Waiting = true;
            local Soon = u97.Soon;
            task.delay(4, function() -- Line: 936
                -- upvalues: u97 (ref), Soon (copy), LocalPlayer (ref), u93 (ref), u149 (ref), u36 (ref)
                local os_clock_ret = os.clock();

                while u97.Soon == Soon do
                    local Character = LocalPlayer.Character;
                    local Settings = u93.Settings;
                    local v218;

                    if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u93.State.Profile == nil) then
                        v218 = false;
                    else
                        v218 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                    end;

                    if v218 or os.clock() - os_clock_ret >= 30 then
                        break;
                    end;

                    task.wait(1);
                end;

                if u97.Soon == Soon then
                    u97.Waiting = false;
                    local v219 = u97;
                    v219.Warm = v219.Warm + 1;
                    local Warm = u97.Warm;
                    task.delay(0, function() -- Line: 886
                        -- upvalues: u97 (ref), Warm (copy), u149 (ref), u36 (ref)
                        while u97.Warm == Warm do
                            local success, result = pcall(u149.Step, os.clock());

                            if not success then
                                warn("[JBS UI] shop kit view: " .. tostring(result));

                                return;
                            end;

                            if result == "Stop" or result == "Done" then
                                return;
                            end;

                            task.wait(u36.WAITS[result] or 0);
                        end;
                    end);
                end;
            end);
        end;
    end;

    local function reloaded() -- Line: 957
        -- upvalues: u97 (copy), u149 (ref), LocalPlayer (copy), u93 (copy), u36 (ref)
        local v220 = u97;
        v220.Gen = v220.Gen + 1;

        if u149.Mode() ~= nil then
            local v221 = u97;
            v221.Soon = v221.Soon + 1;
            u97.Waiting = true;
            local Soon = u97.Soon;
            task.delay(4, function() -- Line: 936
                -- upvalues: u97 (ref), Soon (copy), LocalPlayer (ref), u93 (ref), u149 (ref), u36 (ref)
                local os_clock_ret = os.clock();

                while u97.Soon == Soon do
                    local Character = LocalPlayer.Character;
                    local Settings = u93.Settings;
                    local v222;

                    if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u93.State.Profile == nil) then
                        v222 = false;
                    else
                        v222 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                    end;

                    if v222 or os.clock() - os_clock_ret >= 30 then
                        break;
                    end;

                    task.wait(1);
                end;

                if u97.Soon == Soon then
                    u97.Waiting = false;
                    local v223 = u97;
                    v223.Warm = v223.Warm + 1;
                    local Warm = u97.Warm;
                    task.delay(0, function() -- Line: 886
                        -- upvalues: u97 (ref), Warm (copy), u149 (ref), u36 (ref)
                        while u97.Warm == Warm do
                            local success, result = pcall(u149.Step, os.clock());

                            if not success then
                                warn("[JBS UI] shop kit view: " .. tostring(result));

                                return;
                            end;

                            if result == "Stop" or result == "Done" then
                                return;
                            end;

                            task.wait(u36.WAITS[result] or 0);
                        end;
                    end);
                end;
            end);
        end;
    end;

    LocalPlayer.CharacterAppearanceLoaded:Connect(reloaded);
    LocalPlayer:GetAttributeChangedSignal("JBS_BodyApplied"):Connect(reloaded);
    LocalPlayer:GetAttributeChangedSignal("JBS_Cut"):Connect(wake);

    local function check() -- Line: 969
        -- upvalues: u97 (copy), Kit (copy), u149 (ref), wanted (copy), Needs (copy), u36 (ref), LocalPlayer (copy), u93 (copy)
        if u97.Waiting or (Kit.LowGraphics() or u149.Mode() == nil) then
            return;
        end;

        local v224 = wanted();

        for _, v in u97.Shots do
            local v225;

            if v.Color then
                v225 = u36.Key(v.Color, v224.Gen, v.Cut);
            else
                v225 = v224.Key;
            end;

            if Needs(v, v225) then
                local v226 = u97;
                v226.Soon = v226.Soon + 1;
                u97.Waiting = true;
                local Soon = u97.Soon;
                task.delay(4, function() -- Line: 936
                    -- upvalues: u97 (ref), Soon (copy), LocalPlayer (ref), u93 (ref), u149 (ref), u36 (ref)
                    local os_clock_ret = os.clock();

                    while u97.Soon == Soon do
                        local Character = LocalPlayer.Character;
                        local Settings = u93.Settings;
                        local v227;

                        if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u93.State.Profile == nil) then
                            v227 = false;
                        else
                            v227 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                        end;

                        if v227 or os.clock() - os_clock_ret >= 30 then
                            break;
                        end;

                        task.wait(1);
                    end;

                    if u97.Soon == Soon then
                        u97.Waiting = false;
                        local v228 = u97;
                        v228.Warm = v228.Warm + 1;
                        local Warm = u97.Warm;
                        task.delay(0, function() -- Line: 886
                            -- upvalues: u97 (ref), Warm (copy), u149 (ref), u36 (ref)
                            while u97.Warm == Warm do
                                local success, result = pcall(u149.Step, os.clock());

                                if not success then
                                    warn("[JBS UI] shop kit view: " .. tostring(result));

                                    return;
                                end;

                                if result == "Stop" or result == "Done" then
                                    return;
                                end;

                                task.wait(u36.WAITS[result] or 0);
                            end;
                        end);
                    end;
                end);

                return;
            end;
        end;
    end;

    u93.State.ProfileChanged:Connect(check);
    u93.State.SessionChanged:Connect(function() -- Line: 983
        -- upvalues: u149 (ref), check (copy)
        u149.Loud(os.clock());
        check();
    end);

    local function graphics() -- Line: 991
        -- upvalues: u97 (copy), update (copy), Kit (copy), clearViews (copy), u149 (ref), LocalPlayer (copy), u93 (copy), u36 (ref)
        if u97.Open then
            update();

            return;
        end;

        if Kit.LowGraphics() then
            if u97.Live then
                clearViews();
            end;
        elseif not (u149.Primed or u97.Waiting) then
            local v229 = u97;
            v229.Soon = v229.Soon + 1;
            u97.Waiting = true;
            local Soon = u97.Soon;
            task.delay(4, function() -- Line: 936
                -- upvalues: u97 (ref), Soon (copy), LocalPlayer (ref), u93 (ref), u149 (ref), u36 (ref)
                local os_clock_ret = os.clock();

                while u97.Soon == Soon do
                    local Character = LocalPlayer.Character;
                    local Settings = u93.Settings;
                    local v230;

                    if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u93.State.Profile == nil) then
                        v230 = false;
                    else
                        v230 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                    end;

                    if v230 or os.clock() - os_clock_ret >= 30 then
                        break;
                    end;

                    task.wait(1);
                end;

                if u97.Soon == Soon then
                    u97.Waiting = false;
                    local v231 = u97;
                    v231.Warm = v231.Warm + 1;
                    local Warm = u97.Warm;
                    task.delay(0, function() -- Line: 886
                        -- upvalues: u97 (ref), Warm (copy), u149 (ref), u36 (ref)
                        while u97.Warm == Warm do
                            local success, result = pcall(u149.Step, os.clock());

                            if not success then
                                warn("[JBS UI] shop kit view: " .. tostring(result));

                                return;
                            end;

                            if result == "Stop" or result == "Done" then
                                return;
                            end;

                            task.wait(u36.WAITS[result] or 0);
                        end;
                    end);
                end;
            end);
        end;
    end;

    if u93.Settings and u93.Settings.Changed then
        u93.Settings.Changed:Connect(function(p232, p233) -- Line: 1003
            -- upvalues: u97 (copy), update (copy), Kit (copy), clearViews (copy), u149 (ref), LocalPlayer (copy), u93 (copy), u36 (ref), turning (copy)
            if type(p233) ~= "table" or (p233.AudienceEffects or (p233.ReducedEffects or p233.LowDetail)) then
                if u97.Open then
                    update();
                elseif Kit.LowGraphics() then
                    if u97.Live then
                        clearViews();
                    end;
                elseif not (u149.Primed or u97.Waiting) then
                    local v234 = u97;
                    v234.Soon = v234.Soon + 1;
                    u97.Waiting = true;
                    local Soon = u97.Soon;
                    task.delay(4, function() -- Line: 936
                        -- upvalues: u97 (ref), Soon (copy), LocalPlayer (ref), u93 (ref), u149 (ref), u36 (ref)
                        local os_clock_ret = os.clock();

                        while u97.Soon == Soon do
                            local Character = LocalPlayer.Character;
                            local Settings = u93.Settings;
                            local v235;

                            if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u93.State.Profile == nil) then
                                v235 = false;
                            else
                                v235 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                            end;

                            if v235 or os.clock() - os_clock_ret >= 30 then
                                break;
                            end;

                            task.wait(1);
                        end;

                        if u97.Soon == Soon then
                            u97.Waiting = false;
                            local v236 = u97;
                            v236.Warm = v236.Warm + 1;
                            local Warm = u97.Warm;
                            task.delay(0, function() -- Line: 886
                                -- upvalues: u97 (ref), Warm (copy), u149 (ref), u36 (ref)
                                while u97.Warm == Warm do
                                    local success, result = pcall(u149.Step, os.clock());

                                    if not success then
                                        warn("[JBS UI] shop kit view: " .. tostring(result));

                                        return;
                                    end;

                                    if result == "Stop" or result == "Done" then
                                        return;
                                    end;

                                    task.wait(u36.WAITS[result] or 0);
                                end;
                            end);
                        end;
                    end);
                end;
            end;

            if type(p233) ~= "table" or p233.ReducedMotion then
                turning();
            end;
        end);
    end;

    pcall(function() -- Line: 1013
        -- upvalues: graphics (copy)
        UserSettings():GetService("UserGameSettings"):GetPropertyChangedSignal("SavedQualityLevel"):Connect(graphics);
    end);
    u97.Soon = u97.Soon + 1;
    u97.Waiting = true;
    local Soon = u97.Soon;
    task.delay(4, function() -- Line: 936
        -- upvalues: u97 (copy), Soon (copy), LocalPlayer (copy), u93 (copy), u149 (ref), u36 (ref)
        local os_clock_ret = os.clock();

        while u97.Soon == Soon do
            local Character = LocalPlayer.Character;
            local Settings = u93.Settings;
            local v237;

            if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u93.State.Profile == nil) then
                v237 = false;
            else
                v237 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
            end;

            if v237 or os.clock() - os_clock_ret >= 30 then
                break;
            end;

            task.wait(1);
        end;

        if u97.Soon == Soon then
            u97.Waiting = false;
            local v238 = u97;
            v238.Warm = v238.Warm + 1;
            local Warm = u97.Warm;
            task.delay(0, function() -- Line: 886
                -- upvalues: u97 (ref), Warm (copy), u149 (ref), u36 (ref)
                while u97.Warm == Warm do
                    local success, result = pcall(u149.Step, os.clock());

                    if not success then
                        warn("[JBS UI] shop kit view: " .. tostring(result));

                        return;
                    end;

                    if result == "Stop" or result == "Done" then
                        return;
                    end;

                    task.wait(u36.WAITS[result] or 0);
                end;
            end);
        end;
    end);

    u109 = function(p239, p240) -- Line: 1019
        -- upvalues: u97 (copy), u2 (ref), u92 (copy), u93 (copy), u95 (copy)
        for _, v in u97.Tiles do
            v.Lift(false);
        end;

        u2.Open(u92, u93, p239, {
            pending = u95.pending,
            profile = u95.profile,
            price = u95.price,
            lock = u95.lock,
            needCash = u95.needCash
        }, u97, p240);
    end;

    function u97.OpenKit(p241, p242) -- Line: 1025
        -- upvalues: u96 (copy), u109 (ref)
        for _, v in u96 do
            if v.Key == p241 then
                u109(v, p242);

                return true;
            end;
        end;

        return false;
    end;

    if RunService:IsStudio() then
        u101:GetAttributeChangedSignal("DevOpen"):Connect(function() -- Line: 1035
            -- upvalues: u101 (copy), u97 (copy)
            local Attribute = u101:GetAttribute("DevOpen");

            if Attribute ~= nil then
                u101:SetAttribute("DevOpen", nil);
                local OpenKit = u97.OpenKit;
                local string_split = string.split;
                local v243 = tostring(Attribute);
                OpenKit(table.unpack(string_split(v243, " ")));
            end;
        end);
        u101:GetAttributeChangedSignal("DevStale"):Connect(function() -- Line: 1043
            -- upvalues: u101 (copy), u97 (copy), u149 (ref), LocalPlayer (copy), u93 (copy), u36 (ref)
            if u101:GetAttribute("DevStale") ~= nil then
                u101:SetAttribute("DevStale", nil);
                local v244 = u97;
                v244.Gen = v244.Gen + 1;

                if u149.Mode() ~= nil then
                    local v245 = u97;
                    v245.Soon = v245.Soon + 1;
                    u97.Waiting = true;
                    local Soon2 = u97.Soon;
                    task.delay(4, function() -- Line: 936
                        -- upvalues: u97 (ref), Soon2 (copy), LocalPlayer (ref), u93 (ref), u149 (ref), u36 (ref)
                        local os_clock_ret = os.clock();

                        while u97.Soon == Soon2 do
                            local Character = LocalPlayer.Character;
                            local Settings = u93.Settings;
                            local v246;

                            if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u93.State.Profile == nil) then
                                v246 = false;
                            else
                                v246 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                            end;

                            if v246 or os.clock() - os_clock_ret >= 30 then
                                break;
                            end;

                            task.wait(1);
                        end;

                        if u97.Soon == Soon2 then
                            u97.Waiting = false;
                            local v247 = u97;
                            v247.Warm = v247.Warm + 1;
                            local Warm = u97.Warm;
                            task.delay(0, function() -- Line: 886
                                -- upvalues: u97 (ref), Warm (copy), u149 (ref), u36 (ref)
                                while u97.Warm == Warm do
                                    local success, result = pcall(u149.Step, os.clock());

                                    if not success then
                                        warn("[JBS UI] shop kit view: " .. tostring(result));

                                        return;
                                    end;

                                    if result == "Stop" or result == "Done" then
                                        return;
                                    end;

                                    task.wait(u36.WAITS[result] or 0);
                                end;
                            end);
                        end;
                    end);
                end;
            end;
        end);
    end;

    local function costOf(p248) -- Line: 1054
        -- upvalues: u8 (ref), Products (ref), RunService (ref), u95 (copy), StockView (ref), Kit (copy)
        local Product = p248.Kit.Product;

        if Product.Kind ~= "JazzCash" then
            local v249 = u8.CostWords(Product, Products.TestHere(RunService:IsStudio())) or u95.price(Product);

            if not Product.Supply then
                return v249, false;
            end;

            local v250, v251 = StockView.Read(Product);
            local v252 = StockView.Words(Product, v251, not p248.Roomy);

            if v250 ~= "Out" then
                v252 = v249 .. (p248.OneLine and "  ·  " or "\n") .. v252;
            end;

            return v252, v250 ~= "Open";
        end;

        local JazzCash = u95.profile().JazzCash;
        local v253 = tonumber(JazzCash) or 0;
        local math_max_ret = math.max(0, v253);
        local v254 = Kit.Format.Number(Product.Cash);

        if Product.Cash <= math_max_ret then
            return v254, false;
        end;

        if p248.Wide then
            v254 = Kit.Format.Number(math_max_ret) .. " / " .. v254;
        end;

        return v254, true;
    end;

    local function refreshBanner(p255) -- Line: 1074
        -- upvalues: KitOwned (ref), u95 (copy), hasPass (copy), StockView (ref), u8 (ref), Products (ref), RunService (ref)
        local Product = p255.Kit.Product;
        local Kit2 = p255.Kit;
        local v256 = KitOwned.All(u95.profile(), Kit2.Product.Bundle.Looks, hasPass);
        local v257, v258 = StockView.Read(Product);
        p255.Sticker.Frame.Visible = not v256 and (p255.Kit.Limited or p255.Kit.New);
        p255.Price.Text = v256 and "✓ Owned" or (Product.Supply and v257 == "Out" and "Sold out" or (u8.CostWords(Product, Products.TestHere(RunService:IsStudio())) or u95.price(Product)));
        p255.Left.Text = not (Product.Supply and (v257 ~= "Out" or v256) and (not v256 or v257 ~= "Unknown")) and "" or StockView.Words(Product, v258, v257 == "Unknown");
        p255.Price.TextTransparency = Product.Supply and (v257 ~= "Open" and not v256) and 0.35 or 0;
    end;

    function u97.Refresh() -- Line: 1083
        -- upvalues: u97 (copy), refreshBanner (copy), KitOwned (ref), u95 (copy), hasPass (copy), costOf (copy), u2 (ref), turning (copy)
        for _, v in u97.Tiles do
            if v.Banner then
                refreshBanner(v);
            else
                local Kit2 = v.Kit;
                local v259 = KitOwned.All(u95.profile(), Kit2.Product.Bundle.Looks, hasPass);
                v.Mine.Visible = v259;
                v.Sticker.Frame.Visible = not v259 and (v.Kit.Limited or v.Kit.New);

                if v.Edition then
                    v.Edition.Visible = not v259;
                end;

                v.Cost.Visible = not v259;
                local v260, v261 = costOf(v);
                v.CostText.Text = v260;

                if v.Kit.Product.Supply then
                    v.Cost.Size = UDim2.fromOffset(0, string.find(v260, "\n", 1, true) and 42 or 26);
                end;

                v.CostText.TextTransparency = v261 and 0.35 or 0;
            end;
        end;

        u2.Refresh();
        turning();
    end;

    function u97.SetOpen(p262) -- Line: 1106
        -- upvalues: u97 (copy), u149 (ref), u2 (ref), update (copy)
        if u97.Open ~= p262 then
            u97.Open = p262;

            if p262 then
                for i, v in u97.Shots do
                    if v.Still == nil and v.Next == nil then
                        v.Tries = 0;
                        v.TryKey = nil;
                        u149.RetryAt[i] = nil;
                    end;
                end;

                u97.Refresh();
            else
                u2.Close(u97);
            end;

            update();
        end;
    end;

    function u97.SetNear(p263) -- Line: 1124
        -- upvalues: u97 (copy), update (copy)
        if u97.Near ~= p263 then
            u97.Near = p263;
            update();
        end;
    end;

    function u97.Enter() -- Line: 1130
        -- upvalues: Kit (copy), u108 (copy), Theme (copy)
        if Kit.Reduced() then
            return;
        end;

        u108.Lift.Scale = 0.97;
        Kit.tween(u108.Lift, Theme.Motion.Long, {
            Scale = 1
        }, Theme.Motion.EaseBack);
    end;

    local function layBanner(u264, p265, p266, p267) -- Line: 1139
        -- upvalues: u8 (ref), Kit (copy), u7 (ref), u97 (copy)
        local BANNER = u8.BANNER;
        local v268 = u8.Banner(p265, p266, Kit.MinTouch);
        local Frame = u264.Frame;
        local Frame2 = u264.Frame;
        local UDim2_fromOffset_ret = UDim2.fromOffset(BANNER.Pad, p267);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(v268.W, v268.H);
        Frame.Position = UDim2_fromOffset_ret;
        Frame2.Size = UDim2_fromOffset_ret2;
        local v269 = u7.Words(Kit, u264.Panels[1].Word.TextSize, function() -- Line: 1144
            -- upvalues: u264 (copy), u97 (ref)
            if u264.Frame.Parent and u97.Laid then
                u97.Layout(u97.Laid[1], u97.Laid[2]);
            end;
        end);
        local v270 = 50 + v269.Most + 16 <= v268.PanelW;
        local v271 = (v268.PanelH >= 180 or not v270) and 30 or 26;

        for i, v in u264.Panels do
            v.Frame.Position = UDim2.fromOffset(BANNER.Inset + (i - 1) % v268.Cols * (v268.PanelW + BANNER.Gap), BANNER.Inset + (i - 1) // v268.Cols * (v268.PanelH + BANNER.Gap));
            v.Frame.Size = UDim2.fromOffset(v268.PanelW, v268.PanelH);
            v.Glow.Size = UDim2.fromOffset(math.floor(v268.PanelH * 1.1), (math.floor(v268.PanelH * 1.1)));
            v.Tag.Size = UDim2.fromOffset(not v270 and 40 or 50 + v269[v.Color], v271);
            local v272 = v270 and 17 or 22;

            if v.GemSize ~= v272 then
                v.GemSize = v272;
                v.Gem:ClearAllChildren();
                u7.Gem(Kit, v.Gem, v.Color, v272, 14);
            end;

            v.Gem.Size = UDim2.fromOffset(v272, v272);
            local Gem = v.Gem;
            local v273;

            if v270 then
                v273 = UDim2.new(0, 19, 0.5, 0);
            else
                v273 = UDim2.fromScale(0.5, 0.5);
            end;

            Gem.Position = v273;
            v.Word.Visible = v270;
            local Word = v.Word;
            local Word2 = v.Word;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(36, 0);
            local UDim2_new_ret = UDim2.new(0, v269[v.Color] + 2, 1, 0);
            Word.Position = UDim2_fromOffset_ret3;
            Word2.Size = UDim2_new_ret;
        end;

        local v274 = v268.H - v268.Bar;

        if v268.Upright then
            local v275 = v274 + 6 + 34 + v268.SubH + 8;
            local Name = u264.Name;
            local Name2 = u264.Name;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(18, v274 + 6);
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(v268.LeftW, 34);
            Name.Position = UDim2_fromOffset_ret3;
            Name2.Size = UDim2_fromOffset_ret4;
            local Sub = u264.Sub;
            local Sub2 = u264.Sub;
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(18, v274 + 40);
            local UDim2_fromOffset_ret6 = UDim2.fromOffset(v268.LeftW, v268.SubH);
            Sub.Position = UDim2_fromOffset_ret5;
            Sub2.Size = UDim2_fromOffset_ret6;
            local Left = u264.Left;
            local Vector2_zero = Vector2.zero;
            u264.Price.AnchorPoint = Vector2.zero;
            Left.AnchorPoint = Vector2_zero;
            local Left2 = u264.Left;
            local Left3 = Enum.TextXAlignment.Left;
            u264.Price.TextXAlignment = Enum.TextXAlignment.Left;
            Left2.TextXAlignment = Left3;
            local Price = u264.Price;
            local Price2 = u264.Price;
            local UDim2_fromOffset_ret7 = UDim2.fromOffset(18, v275);
            local UDim2_fromOffset_ret8 = UDim2.fromOffset(v268.PriceW, 32);
            Price.Position = UDim2_fromOffset_ret7;
            Price2.Size = UDim2_fromOffset_ret8;
            local Left4 = u264.Left;
            local Left5 = u264.Left;
            local UDim2_fromOffset_ret9 = UDim2.fromOffset(18, v275 + 32);
            local UDim2_fromOffset_ret10 = UDim2.fromOffset(v268.PriceW, 24);
            Left4.Position = UDim2_fromOffset_ret9;
            Left5.Size = UDim2_fromOffset_ret10;
            local Button = u264.Button;
            local Button2 = u264.Button;
            local Vector2_new_ret = Vector2.new(1, 0.5);
            local UDim2_new_ret = UDim2.new(1, -12, 0, v275 + 28);
            Button.AnchorPoint = Vector2_new_ret;
            Button2.Position = UDim2_new_ret;
        else
            local v276 = v268.Bar >= 72;
            local v277 = v274 + (v276 and 7 or 4);
            local v278 = v274 + (v276 and 43 or 34);
            local v279 = -(12 + v268.BtnW + 18);
            local Name = u264.Name;
            local Name2 = u264.Name;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(18, v277);
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(v268.LeftW, v276 and 38 or 32);
            Name.Position = UDim2_fromOffset_ret3;
            Name2.Size = UDim2_fromOffset_ret4;
            local Sub = u264.Sub;
            local Sub2 = u264.Sub;
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(18, v278);
            local UDim2_fromOffset_ret6 = UDim2.fromOffset(v268.LeftW, v268.SubH);
            Sub.Position = UDim2_fromOffset_ret5;
            Sub2.Size = UDim2_fromOffset_ret6;
            local Price = u264.Price;
            local Left = u264.Left;
            local Vector2_new_ret = Vector2.new(1, 0);
            local Vector2_new_ret2 = Vector2.new(1, 0);
            Price.AnchorPoint = Vector2_new_ret;
            Left.AnchorPoint = Vector2_new_ret2;
            local Left2 = u264.Left;
            local Right = Enum.TextXAlignment.Right;
            u264.Price.TextXAlignment = Enum.TextXAlignment.Right;
            Left2.TextXAlignment = Right;
            local Price2 = u264.Price;
            local Price3 = u264.Price;
            local UDim2_new_ret = UDim2.new(1, v279, 0, v277 + 1);
            local UDim2_fromOffset_ret7 = UDim2.fromOffset(v268.PriceW, v276 and 36 or 30);
            Price2.Position = UDim2_new_ret;
            Price3.Size = UDim2_fromOffset_ret7;
            local Left3 = u264.Left;
            local Left4 = u264.Left;
            local UDim2_new_ret2 = UDim2.new(1, v279, 0, v278);
            local UDim2_fromOffset_ret8 = UDim2.fromOffset(v268.PriceW, 22);
            Left3.Position = UDim2_new_ret2;
            Left4.Size = UDim2_fromOffset_ret8;
            local Button = u264.Button;
            local Button2 = u264.Button;
            local Vector2_new_ret3 = Vector2.new(1, 0.5);
            local UDim2_new_ret3 = UDim2.new(1, -12, 1, -math.floor(v268.Bar / 2));
            Button.AnchorPoint = Vector2_new_ret3;
            Button2.Position = UDim2_new_ret3;
        end;

        u264.Button.Size = UDim2.fromOffset(v268.BtnW, v268.BtnH);
        local v280 = v268.Bar >= 72 and not v268.Upright and 34 or 27;

        if u264.NameSize ~= v280 then
            u264.NameSize = v280;
            Kit.minText(u264.Name, v280);
            Kit.minText(u264.Price, v280 == 34 and 28 or 25);
        end;

        local v281 = v268.LeftW < 340 and 15 or 17;

        if u264.SmallSize ~= v281 then
            u264.SmallSize = v281;
            Kit.minText(u264.Sub, v281);
            Kit.minText(u264.Left, v281);
        end;

        return v268.H;
    end;

    function u97.Layout(p282, p283) -- Line: 1208
        -- upvalues: u97 (copy), u8 (ref), layBanner (copy), Kit (copy), u4 (ref), u101 (copy), StockView (ref)
        u97.Laid = { p282, p283 };
        local Pad = u8.GRID.Pad;
        local v284 = Pad;
        local v285 = {};

        for _, v in u97.Tiles do
            if v.Banner then
                Pad = Pad + (layBanner(v, p282, p283, Pad) + 16);
            else
                table.insert(v285, v);
            end;
        end;

        local v286 = #v285;
        local v287, v288, v289, v290 = u8.Grid(p282, v286);
        local math_max_ret = math.max(v288 == 1 and v289 >= 130 and 40 or 36, Kit.MinTouch or 0);
        local v291 = 0;
        local v292 = 0;
        local v293 = 24;
        local v294 = 0;
        local v295 = false;

        for i = 1, 2 do
            v292 = u8.TileH(v288, v289, p283, v290, v291);
            v295 = v292 >= 250;
            v293 = v295 and 30 or 24;
            v294 = v292 - math_max_ret - 12 - v293;
            local _ = i;
            v291 = 0;

            for _, v in v285 do
                if v.Plate then
                    local math_clamp_ret = math.clamp(v294 * 0.2 * 0.8, 16, u4.Height);
                    local math_floor_ret = math.floor(math_clamp_ret);
                    v.Plate.SetHeight(math_floor_ret);
                    v.Plate.SetMaxWidth(v289 - 10);
                    local math_floor_ret2 = math.floor((v294 * 0.2 - math_floor_ret) / 2);
                    v.PlateY = math.max(0, math_floor_ret2) + 6;
                    local v296 = v.Sticker.Foot() + v.Plate.Above() - v.PlateY;
                    v291 = math.max(v291, v296);
                end;
            end;
        end;

        local v297 = v292 + v291;
        local v298 = 2 * v284 + v288 * v297 + (v288 - 1) * v290;
        local v299;

        if v286 > 0 then
            v299 = Pad - v284 + v298;
        else
            v299 = Pad - 16 + v284;
        end;

        u101.Size = UDim2.new(1, 0, 0, v299);

        for i, v in v285 do
            local math_floor_ret = math.floor((i - 1) / v287);
            local math_min_ret = math.min(v287, v286 - math_floor_ret * v287);
            local v300 = v284 + math.floor((p282 - 2 * v284 - (math_min_ret * v289 + (math_min_ret - 1) * v290)) / 2);
            local Frame = v.Frame;
            local Frame2 = v.Frame;
            local UDim2_fromOffset_ret = UDim2.fromOffset(v300 + (i - 1) % v287 * (v289 + v290), Pad + math_floor_ret * (v297 + v290));
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(v289, v297);
            Frame.Position = UDim2_fromOffset_ret;
            Frame2.Size = UDim2_fromOffset_ret2;
            local Button = v.Button;
            local Button2 = v.Button;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(8, v297 - math_max_ret - 8);
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(v289 - 16, math_max_ret);
            Button.Position = UDim2_fromOffset_ret3;
            Button2.Size = UDim2_fromOffset_ret4;
            Kit.minText(v.Button.Label, v289 >= 130 and 18 or 15);
            local Name = v.Name;
            local Name2 = v.Name;
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(4, v297 - math_max_ret - 10 - v293);
            local UDim2_fromOffset_ret6 = UDim2.fromOffset(v289 - 8, v293);
            Name.Position = UDim2_fromOffset_ret5;
            Name2.Size = UDim2_fromOffset_ret6;
            Kit.minText(v.Name, v295 and 26 or 20);
            local View = v.View;
            local View2 = v.View;
            local UDim2_fromOffset_ret7 = UDim2.fromOffset(2, v291 + 4);
            local UDim2_fromOffset_ret8 = UDim2.fromOffset(v289 - 4, v294);
            View.Position = UDim2_fromOffset_ret7;
            View2.Size = UDim2_fromOffset_ret8;
            v.Wide = v289 >= 150;
            v.Roomy = v289 >= 170;
            v.OneLine = v289 >= 190;

            if v.Edition then
                local v301 = v289 < 190;
                local Edition = v.Edition;
                local v302;

                if v301 then
                    v302 = string.gsub(StockView.Edition(v.Kit.Product), " of ", " of\n");
                else
                    v302 = StockView.Edition(v.Kit.Product);
                end;

                Edition.Text = v302;
                Kit.minText(v.Edition, v295 and 22 or 18);
                v.Edition.Size = UDim2.fromOffset(120, (v295 and 24 or 20) * (v301 and 2 or 1));
            end;

            v.Cost.Position = UDim2.fromOffset(math.floor(v289 / 2), v291 + 4 + v294 - (v295 and 8 or 4));

            if v.Plate then
                v.Plate.Frame.Position = UDim2.new(0.5, 0, 0, v.PlateY + v291);
            end;
        end;

        local math_clamp_ret = math.clamp((v288 ~= 1 and 125 or (v298 - v291) / 2) + 20, 112, 190);
        u97.BannerH = math.floor(math_clamp_ret);
        u97.Refresh();

        return v299;
    end;

    function u97.DevState() -- Line: 1288
        -- upvalues: wanted (copy), u97 (copy), u36 (ref), Needs (copy), onView (copy), KitOwned (ref), u95 (copy), hasPass (copy), u2 (ref), u149 (ref), u148 (copy)
        local v303 = wanted();
        local Key = v303.Key;
        local v304 = {};
        local v305 = {};
        local v306 = 0;

        for i, v in u97.Shots do
            local v307 = v.Still or v.Next;

            if v307 then
                v307 = v307.DevState();
            end;

            local v308;

            if v.Color then
                v308 = u36.Key(v.Color, v303.Gen, v.Cut);
            else
                v308 = v303.Key;
            end;

            if Needs(v, v308) then
                v306 = v306 + 1;
            end;

            if v.Color then
                local v309 = {
                    Color = v.Color
                };
                local v310;

                if v.Still == nil then
                    v310 = false;
                else
                    v310 = v.Still.Built;
                end;

                v309.Built = v310;
                local v311;

                if v.Still == nil then
                    v311 = false;
                else
                    v311 = v.Key ~= v308;
                end;

                v309.Stale = v311;
                v309.Tries = v.Tries;
                v309.Made = v.Key;
                local v312;

                if v307 then
                    v312 = v307.Cut;
                else
                    v312 = v307;
                end;

                v309.Cut = v312;
                v309.OnView = onView(i);

                if v307 then
                    v307 = v307.Angle;
                end;

                v309.Angle = v307;
                v309.Emblem = v.Emblem.Visible;
                table.insert(v304, v309);
            else
                local table_find_ret = table.find(u97.Tiles, v);
                local v313 = {
                    Key = v.Kit.Key
                };
                local v314;

                if v.Still == nil then
                    v314 = false;
                else
                    v314 = v.Still.Built;
                end;

                v313.Built = v314;
                local v315;

                if v.Next == nil then
                    v315 = false;
                else
                    v315 = v.Next.Busy;
                end;

                v313.Busy = v315;
                local v316;

                if v.Still == nil then
                    v316 = false;
                else
                    v316 = v.Key ~= Key;
                end;

                v313.Stale = v316;
                v313.Tries = v.Tries;
                v313.Made = v.Key;
                local v317;

                if v307 then
                    v317 = v307.Chair;
                else
                    v317 = v307;
                end;

                v313.Chair = v317;
                local v318;

                if v307 then
                    v318 = v307.Instrument;
                else
                    v318 = v307;
                end;

                v313.Instrument = v318;
                local v319;

                if v307 then
                    v319 = v307.Kind;
                else
                    v319 = v307;
                end;

                v313.Kind = v319;
                local v320;

                if v307 then
                    v320 = v307.Seated;
                else
                    v320 = v307;
                end;

                v313.Seated = v320;
                local v321;

                if v307 then
                    v321 = v307.Prop;
                else
                    v321 = v307;
                end;

                v313.Prop = v321;
                v313.OnView = onView(i);

                if v307 then
                    v307 = v307.Angle;
                end;

                v313.Angle = v307;
                local Kit2 = v.Kit;
                v313.Owned = KitOwned.All(u95.profile(), Kit2.Product.Bundle.Looks, hasPass);
                v313.Sticker = v.Sticker.Frame.Visible;
                v313.Title = v.Plate and v.Plate.Title;
                v313.Emblem = v.Emblem.Visible;
                v313.Button = v.Button.Label.Text;
                v313.Cost = v.Cost.Visible and v.CostText.Text or nil;
                v305[table_find_ret] = v313;
            end;
        end;

        for i, v in u97.Tiles do
            if v.Banner then
                local v322 = {
                    Banner = true,
                    Key = v.Kit.Key,
                    Colors = v304
                };
                local Kit2 = v.Kit;
                v322.Owned = KitOwned.All(u95.profile(), Kit2.Product.Bundle.Looks, hasPass);
                v322.Sticker = v.Sticker.Frame.Visible;
                v322.Button = v.Button.Label.Text;
                v322.Cost = v.Price.Text;
                v322.Left = v.Left.Text;
                v305[i] = v322;
            end;
        end;

        local v323 = u2.DevState();
        local v324 = {
            Kits = true,
            Open = u97.Open,
            Near = u97.Near,
            Live = u97.Live,
            Turning = u97.Turner ~= nil,
            Covered = v323.Open,
            Tiles = v305,
            Want = Key,
            Gen = u97.Gen,
            Shows = table.clone(u97.Shows),
            Clock = math.floor(u97.Clock * 100 + 0.5) / 100,
            Window = v323.Open,
            WindowKit = v323.Kit,
            Buy = v323.Buy,
            Rows = v323.Rows,
            Viewer = v323,
            Mode = u149.Mode(),
            Primed = u149.Primed,
            Builds = u149.Builds,
            Pending = v306,
            Waiting = u97.Waiting,
            Lean = u148
        };
        local v325;

        if u149.LoudAt then
            local v326 = (os.clock() - u149.LoudAt) * 10 + 0.5;
            v325 = math.floor(v326) / 10;
        else
            v325 = nil;
        end;

        v324.SongAgo = v325;

        return v324;
    end;

    return u97;
end;

return u8;