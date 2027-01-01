-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Products = require(Shared.Products);
local Progression = require(Shared.Progression);
local ShopKits = require(script.Parent:WaitForChild("ShopKits"));
local u1 = nil;
local u2 = nil;
local u3 = nil;
local u4 = nil;

local function deps() -- Line: 70
    -- upvalues: u1 (ref), u2 (ref), u3 (ref), u4 (ref)
    if u1 then
        return;
    end;

    u1 = require(script.Parent:WaitForChild("AvatarPreview"));
    u2 = require(script.Parent:WaitForChild("KitViewer"));
    u3 = require(script.Parent:WaitForChild("ShopArt"));
    local success, result = pcall(function() -- Line: 77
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

    u4 = result;
end;

local v5 = {};
local Starter = Products.Starter;
local u6 = {
    Outfit = "Suit",
    Finish = "Instrument",
    Stand = "Stand/Chair"
};
local Color3_new_ret = Color3.new(1, 1, 1);
local Plan = ShopKits.Plan;
local u7 = {};
v5.Plan = u7;
u7.AFTER = 7.5;
u7.LATE = Plan.WAITS.Quiet;
u7.WARM = 4;
u7.SETTLE = 1.3;
u7.Needs = Plan.Needs;
u7.WAITS = {
    Built = 0,
    Gap = 0,
    Busy = 0.1,
    Retry = 0.25,
    Quiet = 0.25
};

function u7.Key(p8, p9, p10, p11) -- Line: 135
    -- upvalues: Plan (copy)
    return Plan.Key(Plan.Fav(p8, p9), p10, p11);
end;

function u7.Hold(p12, p13, p14) -- Line: 139
    -- upvalues: Plan (copy)
    local v15 = p13 + (tonumber(p14) or 0) - Plan.QUIET_FOR;

    if p12 == nil or v15 > p12 then
        return v15;
    end;

    return p12;
end;

function u7.Frames(p16, p17) -- Line: 147
    -- upvalues: Plan (copy)
    local v18 = tonumber(p16) or 0;

    return v18 <= 0 and 0 or (v18 - 1) * (not p17 and 1 or Plan.GAP_MAX) + 2 + (not p17 and 0 or Plan.GAP_MAX - 1);
end;

function u7.new(u19) -- Line: 157
    -- upvalues: Plan (copy), u7 (copy)
    local u20 = nil;
    local u25 = Plan.new({
        state = function() -- Line: 160, Name: state
            -- upvalues: u20 (ref), u19 (copy)
            u20 = u19.state();

            return u20;
        end,

        want = u19.want,

        count = function() -- Line: 165, Name: count
            return 1;
        end,

        needs = function(p21, p22) -- Line: 168, Name: needs
            -- upvalues: u19 (copy)
            return u19.needs(p22);
        end,

        onView = function() -- Line: 171, Name: onView
            return true;
        end,

        busy = function() -- Line: 174, Name: busy
            -- upvalues: u19 (copy)
            return u19.busy();
        end,

        build = function(p23, p24) -- Line: 177, Name: build
            -- upvalues: u19 (copy)
            return u19.build(p24);
        end,

        clock = u19.clock,
        lean = u19.lean
    });
    u25.Primed = u19.keep == false;
    u25.After = tonumber(u19.after) or 0;

    function u25.Mark(p26) -- Line: 187
        -- upvalues: u25 (copy), u7 (ref)
        if u25.After > 0 then
            u25.LoudAt = u7.Hold(u25.LoudAt, p26, u25.After);
        end;
    end;

    function u25.Loud(p27, p28) -- Line: 195
        -- upvalues: u25 (copy), u7 (ref), Plan (ref)
        u25.LoudAt = u7.Hold(u25.LoudAt, p27 + Plan.QUIET_FOR + ((not p28 or u25.After <= 0) and 0 or u7.LATE), u25.After);
    end;

    local Step = u25.Step;

    function u25.Step(p29) -- Line: 201
        -- upvalues: u25 (copy), u20 (ref), Step (copy), Plan (ref)
        local LoudAt = u25.LoudAt;
        u20 = nil;
        local v30, v31 = Step(p29);

        if v30 == "Quiet" and (u20 ~= nil and Plan.Mode(u20) == "Wait") then
            u25.LoudAt = LoudAt;
            u25.Loud(p29);
        end;

        return v30, v31;
    end;

    return u25;
end;

local v32 = {
    StarterBundle = {
        Tone = "Diamond",
        Button = "Ice",
        Dark = Color3.fromRGB(10, 40, 112),
        Mid = Color3.fromRGB(22, 92, 214),
        Hi = Color3.fromRGB(92, 184, 255),
        Paper = Color3.fromRGB(226, 242, 255),
        End = Color3.fromRGB(14, 112, 220),
        Floor = Color3.fromRGB(150, 206, 255),
        Ambient = Color3.fromRGB(150, 154, 164),
        Light = Color3.fromRGB(244, 248, 255)
    },
    KitRudolph = {
        Tone = "Rudolph",
        Button = "Gold",
        Limited = true,
        Dark = Color3.fromRGB(64, 26, 14),
        Mid = Color3.fromRGB(140, 58, 32),
        Hi = Color3.fromRGB(46, 110, 66),
        Paper = Color3.fromRGB(246, 236, 212),
        End = Color3.fromRGB(150, 34, 40),
        Floor = Color3.fromRGB(96, 60, 40),
        Ambient = Color3.fromRGB(156, 144, 130),
        Light = Color3.fromRGB(255, 238, 210)
    }
};
local u33 = v32[Starter] or v32.StarterBundle;
local Dark = u33.Dark;
local Mid = u33.Mid;
local Hi = u33.Hi;
local Paper = u33.Paper;

function v5.new(u34, u35, p36, u37) -- Line: 225
    -- upvalues: deps (copy), RunService (copy), Products (copy), Starter (copy), Progression (copy), u2 (ref), u33 (copy), Paper (copy), Color3_new_ret (copy), Mid (copy), Hi (copy), u3 (ref), Dark (copy), u6 (copy), Players (copy), u4 (ref), ShopKits (copy), u7 (copy), u1 (ref), TweenService (copy), Plan (copy)
    deps();
    local Kit = u34.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u35.State;
    local u38 = RunService:IsStudio();
    local TouchEnabled = game:GetService("UserInputService").TouchEnabled;
    local u39 = Products.ByKey[Starter];
    local u40 = {};

    for _, v in u39.Bundle.Looks do
        local v41 = Progression.CosmeticById[v];
        u40[v41.Kind] = v41;
    end;

    local u42 = {
        Open = false,
        Near = false,
        Live = false,
        Gen = 0,
        Tries = 0,
        Pump = 0,
        Warm = 0,
        Swap = 0,
        Soon = 0,
        Waiting = false,
        Mark = false,
        Running = false,
        KitsWait = 0,
        Keep = p36:IsA("ScrollingFrame")
    };
    u2.Attach(u34, u35);
    local u43 = u2.KitOf(u39, u33.Tone, u33.Limited == true);
    local u44 = new("Frame", {
        Name = "StarterBundle",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 7,
        Size = UDim2.new(1, 0, 0, 150),
        Parent = p36
    });
    u42.Frame = u44;
    local u45 = new("Frame", {
        Name = "Face",
        BorderSizePixel = 0,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Paper,
        Parent = u44
    }, { Kit.corner(Theme.Radius.Large), new("UIScale", {
            Name = "Lift",
            Scale = 1
        }) });
    local u46 = new("UIStroke", {
        Thickness = 3,
        Color = Color3_new_ret,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = u45
    });
    local u47 = new("UIGradient", {
        Rotation = 20,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Mid),
            ColorSequenceKeypoint.new(0.3, Hi),
            ColorSequenceKeypoint.new(0.5, Color3_new_ret),
            ColorSequenceKeypoint.new(0.7, Hi),
            ColorSequenceKeypoint.new(1, Mid)
        }),
        Parent = u46
    });
    local v48 = new("CanvasGroup", {
        Name = "Sky",
        BorderSizePixel = 0,
        ZIndex = 8,
        Position = UDim2.fromOffset(4, 4),
        Size = UDim2.new(1, -8, 1, -8),
        Parent = u45
    });
    v48:SetAttribute("ClipIntended", true);
    local u49 = u3.sky(v48, u33.Tone);
    local u50 = new("Frame", {
        Name = "Stage",
        BackgroundTransparency = 1,
        ZIndex = 10,
        Parent = u45
    });
    local u51 = new("Frame", {
        Name = "Emblem",
        BackgroundTransparency = 1,
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.86, 0.86),
        Visible = Kit.LowGraphics(),
        Parent = u50
    }, { new("UIAspectRatioConstraint", {
            AspectRatio = 1
        }) });
    u3.lookIcon("Outfit", u33.Tone, u51);
    local u52 = new("Frame", {
        Name = "Horn",
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 10,
        Parent = u45
    });
    local u53 = Kit.text({
        Name = "Title",
        Font = "Display",
        Size = 40,
        Z = 11,
        Wrap = false,
        Text = string.upper(u39.Name),
        Dim = UDim2.fromOffset(300, 44),
        Color = Color3_new_ret,
        Parent = u45
    });
    u53.TextStrokeColor3 = Color3_new_ret;
    u53.TextStrokeTransparency = 0.2;
    Kit.scaleDown(u53, 18);
    new("UIGradient", {
        Rotation = 12,
        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Dark), ColorSequenceKeypoint.new(0.55, Mid), ColorSequenceKeypoint.new(1, u33.End) }),
        Parent = u53
    });
    local u54 = new("Frame", {
        Name = "Items",
        BackgroundTransparency = 1,
        ZIndex = 11,
        Parent = u45
    });
    local u55 = new("UIGridLayout", {
        CellPadding = UDim2.fromOffset(8, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = u54
    });
    local u56 = {};

    local function pill(p57, p58, p59) -- Line: 283
        -- upvalues: new (copy), Color3_new_ret (ref), u54 (copy), Kit (copy), Theme (copy), Mid (ref), Hi (ref), u3 (ref), u33 (ref), Dark (ref), u56 (copy)
        local v60 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 0.12,
            ZIndex = 11,
            Name = p58,
            BackgroundColor3 = Color3_new_ret,
            LayoutOrder = p57,
            Parent = u54
        };
        local v61 = {};
        local v62 = Kit.corner(Theme.Radius.Pill);
        local v63 = {
            Thickness = 1.5,
            Transparency = 0.1
        };
        local v64;

        if p57 % 2 == 1 then
            v64 = Mid;
        else
            v64 = Hi;
        end;

        v63.Color = v64;
        v63.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        v61[1], v61[2], v61[3] = v62, new("UIStroke", v63), Kit.pad(0, 8, 0, 8);
        local v65 = new("Frame", v60, v61);
        local v66 = new("Frame", {
            Name = "Icon",
            BackgroundTransparency = 1,
            ZIndex = 12,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromScale(1, 0.78),
            Parent = v65
        }, { new("UIAspectRatioConstraint", {
                AspectRatio = 1,
                DominantAxis = Enum.DominantAxis.Height
            }) });

        if p59 then
            u3.lookIcon(p59, u33.Tone, v66);
        else
            local v67 = Kit.icon("coin", v66, 24, 12, "AccentBright");
            local Vector2_new_ret = Vector2.new(0.5, 0.5);
            local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
            v67.AnchorPoint = Vector2_new_ret;
            v67.Position = UDim2_fromScale_ret;
        end;

        local v68 = Kit.text({
            Name = "Word",
            Font = "BodyBold",
            Size = 17,
            Z = 12,
            Wrap = false,
            Text = p58,
            Dim = UDim2.new(1, 0, 1, 0),
            Color = Dark,
            Parent = v65
        });
        Kit.scaleDown(v68, 12);

        if not p59 then
            p58 = "♪ " .. p58;
        end;

        table.insert(u56, p58);

        return {
            Frame = v65,
            Word = v68,
            Pic = v66
        };
    end;

    local u69 = {};

    for i, v in { "Outfit", "Finish", "Stand" } do
        u69[i] = pill(i, u6[v], v);
    end;

    u69[4] = pill(4, Kit.Format.Number(u39.Bundle.JazzCash), nil);
    u69[4].Word.Text = Kit.Format.Number(u39.Bundle.JazzCash) .. " Jazz Cash";
    u56[4] = "♪ " .. Kit.Format.Number(u39.Bundle.JazzCash) .. " Jazz Cash";
    local u70 = Kit.text({
        Name = "Line",
        Font = "BodyMedium",
        Size = 15,
        Z = 11,
        Text = table.concat(u56, " · "),
        Dim = UDim2.fromOffset(200, 40),
        Color = Dark,
        Parent = u45
    });
    u70.Visible = false;

    if u33.Limited then
        u42.Sticker = u3.limitedSticker(u45, 14, {
            Drop = 22
        });
    end;

    local u71 = Kit.button({
        Name = "Buy",
        Text = "",
        TextSize = 22,
        Z = 12,
        Sound = false,
        Style = u33.Button,
        Size = UDim2.fromOffset(200, 60),
        Parent = u45
    });
    u42.Buy = u71;
    local u72 = Kit.button({
        Name = "View",
        Text = "View",
        Style = "Ghost",
        TextSize = 18,
        Z = 12,
        Size = UDim2.fromOffset(140, 44),
        Parent = u45,

        OnClick = function() -- Line: 319, Name: OnClick
            -- upvalues: u42 (copy)
            u42.OpenView();
        end
    });
    u42.View = u72;
    local v73 = new("TextButton", {
        Name = "Hit",
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Selectable = false,
        ZIndex = 13,
        Size = UDim2.fromScale(1, 1),
        Parent = u50
    });

    local function owned() -- Line: 326
        -- upvalues: u37 (copy), u39 (copy)
        local v74 = u37.profile().Owned or {};

        for _, v in u39.Bundle.Looks do
            if v74[v] ~= true then
                return false;
            end;
        end;

        return true;
    end;

    local function over() -- Line: 335
        -- upvalues: u39 (copy)
        local Until = u39.Bundle.Until;
        local v75;

        if type(Until) == "number" then
            v75 = Until <= workspace:GetServerTimeNow();
        else
            v75 = false;
        end;

        return v75;
    end;

    local function act() -- Line: 339
        -- upvalues: owned (copy), u39 (copy), u38 (copy)
        return owned() and "Owned" or (u39.Id == 0 and (u38 and "Test" or "None") or "Buy");
    end;

    function u42.Refresh() -- Line: 347
        -- upvalues: owned (copy), u39 (copy), u38 (copy), u44 (copy), u42 (copy), u2 (ref), u71 (copy), Kit (copy), u37 (copy), u33 (ref)
        local v76 = owned() and "Owned" or (u39.Id == 0 and (u38 and "Test" or "None") or "Buy");
        local Until = u39.Bundle.Until;
        local v77;

        if type(Until) == "number" then
            v77 = Until <= workspace:GetServerTimeNow();
        else
            v77 = false;
        end;

        local v78 = not v77;

        if v78 then
            local v79;

            if v76 == "Owned" then
                v79 = u42.HideOwned == true;
            else
                v79 = false;
            end;

            v78 = not v79;
        end;

        u44.Visible = v78;
        u2.Refresh();

        if u71:GetAttribute("Pending") then
            return;
        end;

        local setButtonText = Kit.setButtonText;
        local v80;

        if v76 == "Owned" then
            v80 = "✓ Owned";
        elseif v76 == "Buy" then
            v80 = "Buy · " .. u37.price(u39);
        else
            v80 = v76 == "Test" and "Test grant (Studio only)" or "Coming soon";
        end;

        setButtonText(u71, v80);
        Kit.setStyle(u71, v76 ~= "Owned" and v76 ~= "Buy" and "Ghost" or u33.Button);
        Kit.setEnabled(u71, v76 == "Buy" and true or v76 == "Test");
    end;

    u71.Activated:Connect(function() -- Line: 358
        -- upvalues: u71 (copy), Kit (copy), owned (copy), u39 (copy), u38 (copy), u37 (copy), u35 (copy), Starter (ref)
        if u71:GetAttribute("Disabled") or u71:GetAttribute("Pending") then
            return;
        end;

        Kit.sound("Click");
        local v81 = owned() and "Owned" or (u39.Id == 0 and (u38 and "Test" or "None") or "Buy");

        if v81 == "Buy" then
            u37.pending(u71, function() -- Line: 365
                -- upvalues: u35 (ref), Starter (ref)
                return u35.Actions.Call("Buy", {
                    key = Starter
                });
            end);

            return;
        end;

        if v81 == "Test" then
            u37.pending(u71, function() -- Line: 369
                -- upvalues: u35 (ref), Starter (ref)
                return u35.Actions.Call("TestGrant", {
                    key = Starter
                });
            end);
        end;
    end);

    local function lift(p82) -- Line: 374
        -- upvalues: Kit (copy), u45 (copy), Theme (copy), u46 (copy)
        Kit.tween(u45.Lift, Theme.Motion.Quick, {
            Scale = p82 and 1.008 or 1
        });
        Kit.tween(u46, Theme.Motion.Quick, {
            Thickness = p82 and 4 or 3
        });
    end;

    u45.MouseEnter:Connect(function() -- Line: 379
        -- upvalues: u2 (ref), lift (copy)
        if not u2.IsOpen() then
            lift(true);
        end;
    end);
    u45.MouseLeave:Connect(function() -- Line: 384
        -- upvalues: lift (copy)
        lift(false);
    end);

    for _, v in { u71, u72 } do
        v.SelectionGained:Connect(function() -- Line: 388
            -- upvalues: lift (copy)
            lift(true);
        end);
        v.SelectionLost:Connect(function() -- Line: 391
            -- upvalues: lift (copy)
            lift(false);
        end);
    end;

    u37.fetchPrice(u39);

    function u42.OpenView() -- Line: 398
        -- upvalues: lift (copy), u2 (ref), u34 (copy), u35 (copy), u43 (copy), u37 (copy), u42 (copy)
        lift(false);

        return u2.Open(u34, u35, u43, {
            pending = u37.pending,
            profile = u37.profile,
            price = u37.price,
            lock = u37.lock,

            onBuy = function() -- Line: 402, Name: onBuy
                -- upvalues: u42 (ref)
                if u42.OnViewBuy then
                    u42.OnViewBuy();
                end;
            end
        }, u42);
    end;

    v73.Activated:Connect(function() -- Line: 409
        -- upvalues: Kit (copy), u42 (copy)
        Kit.sound("Click");
        u42.OpenView();
    end);

    if RunService:IsStudio() then
        u44:GetAttributeChangedSignal("DevOpen"):Connect(function() -- Line: 414
            -- upvalues: u44 (copy), u42 (copy)
            if u44:GetAttribute("DevOpen") ~= nil then
                u44:SetAttribute("DevOpen", nil);
                u42.OpenView();
            end;
        end);
    end;

    local LocalPlayer = Players.LocalPlayer;
    local u83;

    if u4 then
        u83 = u4.Lean == true;
    else
        u83 = TouchEnabled;
    end;

    local v84 = #ShopKits.Products();
    local u85 = not u42.Keep and 0 or u7.Frames(v84, u83);
    local u86 = (not u42.Keep or v84 <= 0) and 0 or u7.AFTER;
    local u87 = nil;

    local function spec(p88) -- Line: 432
        -- upvalues: Kit (copy), u40 (copy)
        return {
            Mode = "Seated",
            Name = "",
            Title = "",
            VIP = false,
            ShowStand = true,
            Zoom = 0.84,
            Play = not Kit.Reduced(),
            Chair = p88.Chair,
            Instrument = p88.Inst,
            Outfit = u40.Outfit,
            Finish = u40.Finish,
            Stand = u40.Stand,
            Cut = p88.Cut
        };
    end;

    local function wanted() -- Line: 441
        -- upvalues: u1 (ref), u37 (copy), State (copy), u7 (ref), u42 (copy)
        local v89, v90 = u1.Favourite(u37.profile(), State);
        local v91 = u1.MyCut();

        return {
            Chair = v89,
            Inst = v90,
            Cut = v91,
            Key = u7.Key(v89, v90, u42.Gen, v91)
        };
    end;

    local function made() -- Line: 447
        -- upvalues: u42 (copy)
        local v92;

        if u42.Preview == nil then
            v92 = false;
        else
            v92 = u42.Preview.DevState().Model == true;
        end;

        return v92;
    end;

    local function current() -- Line: 451
        -- upvalues: u42 (copy), wanted (copy)
        local v93;

        if u42.Made == nil or (u42.Made ~= wanted().Key or u42.Preview == nil) then
            v93 = false;
        else
            v93 = u42.Preview.DevState().Model == true;
        end;

        return v93;
    end;

    local function viewState() -- Line: 457
        -- upvalues: u42 (copy)
        local v94 = {};
        local v95;

        if u42.Preview == nil then
            v95 = false;
        else
            v95 = u42.Preview.DevState().Model == true;
        end;

        local v96;

        if v95 then
            v96 = u42.Made;
        else
            v96 = nil;
        end;

        v94.Key = v96;
        v94.NextKey = u42.NextKey;
        v94.TryKey = u42.TryKey;
        v94.Tries = u42.Tries;

        return v94;
    end;

    local function drawn() -- Line: 461
        -- upvalues: u51 (copy), Kit (copy), u42 (copy)
        local v97 = Kit.LowGraphics();

        if not v97 then
            if u42.Tries >= 3 then
                local v98;

                if u42.Preview == nil then
                    v98 = false;
                else
                    v98 = u42.Preview.DevState().Model == true;
                end;

                v97 = not v98 and u42.Next == nil;
            else
                v97 = false;
            end;
        end;

        u51.Visible = v97;
    end;

    local function hornOn() -- Line: 465
        -- upvalues: u1 (ref), u37 (copy), State (copy), u42 (copy), Kit (copy), u52 (copy), u40 (copy), TouchEnabled (copy)
        local _, v99 = u1.Favourite(u37.profile(), State);
        local Horn = u42.Horn;

        if Horn then
            if u42.HornInst ~= v99 then
                Horn:SetInstrument(v99);
            end;
        else
            Horn = Kit.instrumentPreview(v99, u52, 11);
            Horn:SetFinish(u40.Finish);
            u42.Horn = Horn;
        end;

        u42.HornInst = v99;

        if Horn.Model == nil then
            Horn:SetInstrument("AltoSax");
        end;

        Horn:SetLive(true, false);

        if Horn.Live and not TouchEnabled then
            Horn:SetSpin(true);
        end;
    end;

    local function newPreview() -- Line: 486
        -- upvalues: u1 (ref), Kit (copy), u50 (copy), u33 (ref)
        local v100 = u1.new(Kit, u50, {
            Z = 10,
            Floor = u33.Floor,
            Ambient = u33.Ambient,
            LightColor = u33.Light
        });
        v100.Tag.Visible = false;
        v100.Frame.Visible = false;

        return v100;
    end;

    local function dropNext() -- Line: 493
        -- upvalues: u42 (copy)
        local v101 = u42;
        v101.Swap = v101.Swap + 1;
        local Next = u42.Next;
        u42.Next = nil;
        u42.NextKey = nil;
        u42.NextSpec = nil;

        if Next then
            Next.SetActive(false);
            Next.Frame.Visible = false;
            u42.Spare = Next;
        end;
    end;

    local function letGo() -- Line: 505
        -- upvalues: u42 (copy), u87 (ref), u51 (copy), Kit (copy)
        u42.Live = false;
        local v102 = u42;
        v102.Warm = v102.Warm + 1;
        local v103 = u42;
        v103.Pump = v103.Pump + 1;
        u42.Running = false;

        if u87 then
            u87.Reset();
        end;

        u42.Made = nil;
        u42.Spec = nil;

        if u42.Preview then
            u42.Preview.SetActive(false);
        end;

        local v104 = u42;
        v104.Swap = v104.Swap + 1;
        local Next = u42.Next;
        u42.Next = nil;
        u42.NextKey = nil;
        u42.NextSpec = nil;

        if Next then
            Next.SetActive(false);
            Next.Frame.Visible = false;
            u42.Spare = Next;
        end;

        if u42.Horn then
            u42.Horn:Destroy();
            u42.Horn = nil;
            u42.HornInst = nil;
        end;

        local v105 = Kit.LowGraphics();

        if not v105 then
            if u42.Tries >= 3 then
                local v106;

                if u42.Preview == nil then
                    v106 = false;
                else
                    v106 = u42.Preview.DevState().Model == true;
                end;

                v105 = not v106 and u42.Next == nil;
            else
                v105 = false;
            end;
        end;

        u51.Visible = v105;
    end;

    local function hold() -- Line: 527
        -- upvalues: u42 (copy)
        u42.Live = false;
        local v107 = u42;
        v107.Swap = v107.Swap + 1;

        if u42.Preview then
            u42.Preview.Hold(true);
        end;

        if u42.Next then
            u42.Next.Hold(true);
        end;

        if u42.Horn then
            u42.Horn:SetSpin(false);

            if not u42.Open then
                u42.Horn:SetLive(false);
            end;
        end;
    end;

    local function swap() -- Line: 545
        -- upvalues: u42 (copy), Kit (copy), u51 (copy)
        local Next = u42.Next;
        local Preview = u42.Preview;

        if not Next then
            return;
        end;

        local v108;

        if Next.DevState().Model == true then
            v108 = u42.NextKey;
        else
            v108 = nil;
        end;

        local NextSpec = u42.NextSpec;
        u42.Preview = Next;
        u42.Made = v108;
        u42.Spec = NextSpec;
        u42.Next = nil;
        u42.NextKey = nil;
        u42.NextSpec = nil;
        Next.Frame.Visible = true;

        if Preview then
            Preview.Frame.Visible = false;
            Preview.SetActive(false);
            u42.Spare = Preview;
        end;

        local v109 = not Kit.Reduced();

        if u42.Spec and u42.Spec.Play ~= v109 then
            u42.Spec.Play = v109;
            Next.Show(u42.Spec);
        end;

        local v110 = Kit.LowGraphics();

        if not v110 then
            if u42.Tries >= 3 then
                local v111;

                if u42.Preview == nil then
                    v111 = false;
                else
                    v111 = u42.Preview.DevState().Model == true;
                end;

                v110 = not v111 and u42.Next == nil;
            else
                v110 = false;
            end;
        end;

        u51.Visible = v110;
    end;

    local function swapSoon() -- Line: 566
        -- upvalues: u42 (copy), swap (copy)
        local v112 = u42;
        v112.Swap = v112.Swap + 1;
        local Swap = u42.Swap;
        task.delay(1.3, function() -- Line: 569
            -- upvalues: u42 (ref), Swap (copy), swap (ref)
            if u42.Swap == Swap and (u42.Live and u42.Next) then
                local success, result = pcall(swap);

                if not success then
                    warn("[JBS UI] shop bundle view: " .. tostring(result));
                end;
            end;
        end);
    end;

    local function goOn(p113, p114, p115) -- Line: 579
        if not p113 then
            return;
        end;

        if p114 and p114.Play ~= p115 then
            p114.Play = p115;
            p113.Show(p114);
        end;

        p113.Hold(false);
    end;

    local function resume() -- Line: 591
        -- upvalues: u42 (copy), Kit (copy), swap (copy), hornOn (copy), u51 (copy)
        u42.Live = true;
        local v116 = u42;
        v116.Warm = v116.Warm + 1;
        local v117 = not Kit.Reduced();
        local Preview = u42.Preview;
        local Spec = u42.Spec;

        if Preview then
            if Spec and Spec.Play ~= v117 then
                Spec.Play = v117;
                Preview.Show(Spec);
            end;

            Preview.Hold(false);
        end;

        local Next = u42.Next;
        local NextSpec = u42.NextSpec;

        if Next then
            if NextSpec and NextSpec.Play ~= v117 then
                NextSpec.Play = v117;
                Next.Show(NextSpec);
            end;

            Next.Hold(false);
        end;

        if u42.Next then
            local v118 = u42;
            v118.Swap = v118.Swap + 1;
            local Swap = u42.Swap;
            task.delay(1.3, function() -- Line: 569
                -- upvalues: u42 (ref), Swap (copy), swap (ref)
                if u42.Swap == Swap and (u42.Live and u42.Next) then
                    local success, result = pcall(swap);

                    if not success then
                        warn("[JBS UI] shop bundle view: " .. tostring(result));
                    end;
                end;
            end);
        end;

        if u42.Wide then
            hornOn();
        end;

        local v119 = Kit.LowGraphics();

        if not v119 then
            if u42.Tries >= 3 then
                local v120;

                if u42.Preview == nil then
                    v120 = false;
                else
                    v120 = u42.Preview.DevState().Model == true;
                end;

                v119 = not v120 and u42.Next == nil;
            else
                v119 = false;
            end;
        end;

        u51.Visible = v119;
    end;

    local function make(p121) -- Line: 609
        -- upvalues: spec (copy), u42 (copy), u1 (ref), Kit (copy), u50 (copy), u33 (ref), swap (copy)
        local v122 = spec(p121);

        if u42.Live then
            local v123;

            if u42.Preview == nil then
                v123 = false;
            else
                v123 = u42.Preview.DevState().Model == true;
            end;

            if v123 then
                local v124 = u42.Next or u42.Spare;

                if not v124 then
                    v124 = u1.new(Kit, u50, {
                        Z = 10,
                        Floor = u33.Floor,
                        Ambient = u33.Ambient,
                        LightColor = u33.Light
                    });
                    v124.Tag.Visible = false;
                    v124.Frame.Visible = false;
                end;

                u42.Next = nil;
                u42.Spare = nil;
                v124.Frame.Visible = false;
                v124.SetActive(false);
                v124.Show(v122);
                v124.SetActive(true);
                v124.Hold(false);
                local Key = p121.Key;
                u42.Next = v124;
                u42.NextKey = Key;
                u42.NextSpec = v122;

                if v124.DevState().Model == true then
                    local v125 = u42;
                    v125.Swap = v125.Swap + 1;
                    local Swap = u42.Swap;
                    task.delay(1.3, function() -- Line: 569
                        -- upvalues: u42 (ref), Swap (copy), swap (ref)
                        if u42.Swap == Swap and (u42.Live and u42.Next) then
                            local success, result = pcall(swap);

                            if not success then
                                warn("[JBS UI] shop bundle view: " .. tostring(result));
                            end;
                        end;
                    end);

                    return true;
                end;

                local v126 = u42;
                v126.Swap = v126.Swap + 1;
                local Next = u42.Next;
                u42.Next = nil;
                u42.NextKey = nil;
                u42.NextSpec = nil;

                if Next then
                    Next.SetActive(false);
                    Next.Frame.Visible = false;
                    u42.Spare = Next;
                end;

                return false;
            end;
        end;

        local v127 = u42;
        v127.Swap = v127.Swap + 1;
        local Next = u42.Next;
        u42.Next = nil;
        u42.NextKey = nil;
        u42.NextSpec = nil;

        if Next then
            Next.SetActive(false);
            Next.Frame.Visible = false;
            u42.Spare = Next;
        end;

        if not u42.Preview then
            local v128 = u1.new(Kit, u50, {
                Z = 10,
                Floor = u33.Floor,
                Ambient = u33.Ambient,
                LightColor = u33.Light
            });
            v128.Tag.Visible = false;
            v128.Frame.Visible = false;
            u42.Preview = v128;
        end;

        local Preview = u42.Preview;
        Preview.Frame.Visible = true;
        Preview.SetActive(false);
        Preview.Show(v122);
        Preview.SetActive(true);
        Preview.Hold(false);
        local v129;

        if u42.Preview == nil then
            v129 = false;
        else
            v129 = u42.Preview.DevState().Model == true;
        end;

        local v130;

        if v129 then
            v130 = p121.Key;
        else
            v130 = nil;
        end;

        u42.Made = v130;
        u42.Spec = v122;

        if not u42.Live then
            local v131 = u42;
            v131.Warm = v131.Warm + 1;
            local Warm = u42.Warm;
            task.delay(1.3, function() -- Line: 641
                -- upvalues: u42 (ref), Warm (copy)
                if u42.Warm == Warm and (not u42.Live and u42.Preview) then
                    u42.Preview.Hold(true);
                end;
            end);
        end;

        local v132;

        if u42.Preview == nil then
            v132 = false;
        else
            v132 = u42.Preview.DevState().Model == true;
        end;

        return v132;
    end;

    local function seen() -- Line: 651
        -- upvalues: u42 (copy), u2 (ref)
        local v133 = u42.Open and u42.Near and not u2.IsOpen();

        return v133;
    end;

    local function quiet() -- Line: 656
        -- upvalues: State (copy)
        local success, result = pcall(function() -- Line: 657
            -- upvalues: State (ref)
            local v134;

            if type(State.Session) == "function" then
                v134 = State.Session() ~= nil;
            else
                v134 = false;
            end;

            local v135;

            if type(State.MyState) == "function" then
                v135 = State.MyState() == "Practice";
            else
                v135 = false;
            end;

            return not v134 and not v135;
        end);

        if success then
            success = result == true;
        end;

        return success;
    end;

    u87 = u7.new({
        state = function() -- Line: 673, Name: state
            -- upvalues: u42 (copy), u2 (ref), Kit (copy), u44 (copy), owned (copy), u39 (copy), LocalPlayer (copy), State (copy)
            local v136 = {
                Open = u42.Open,
                Near = u42.Near,
                Covered = u2.IsOpen()
            };
            local v137 = Kit.LowGraphics() or not u44.Visible;

            if not v137 then
                v137 = not u42.Open;

                if v137 then
                    v137 = owned();

                    if not v137 then
                        local Until = u39.Bundle.Until;

                        if type(Until) == "number" then
                            v137 = Until <= workspace:GetServerTimeNow();
                        else
                            v137 = false;
                        end;
                    end;
                end;
            end;

            v136.Low = v137;
            v136.Character = LocalPlayer.Character ~= nil;
            local success, result = pcall(function() -- Line: 657
                -- upvalues: State (ref)
                local v138;

                if type(State.Session) == "function" then
                    v138 = State.Session() ~= nil;
                else
                    v138 = false;
                end;

                local v139;

                if type(State.MyState) == "function" then
                    v139 = State.MyState() == "Practice";
                else
                    v139 = false;
                end;

                return not v138 and not v139;
            end);

            if success then
                success = result == true;
            end;

            v136.Quiet = success;

            return v136;
        end,

        want = wanted,

        needs = function(p140) -- Line: 677, Name: needs
            -- upvalues: u42 (copy), u7 (ref)
            if u42.TryKey ~= p140.Key then
                u42.TryKey = p140.Key;
                u42.Tries = 0;
            end;

            local Needs = u7.Needs;
            local v141 = {};
            local v142;

            if u42.Preview == nil then
                v142 = false;
            else
                v142 = u42.Preview.DevState().Model == true;
            end;

            local v143;

            if v142 then
                v143 = u42.Made;
            else
                v143 = nil;
            end;

            v141.Key = v143;
            v141.NextKey = u42.NextKey;
            v141.TryKey = u42.TryKey;
            v141.Tries = u42.Tries;

            return Needs(v141, p140.Key);
        end,

        busy = function() -- Line: 683, Name: busy
            -- upvalues: u42 (copy)
            return u42.Next ~= nil;
        end,

        build = function(p144) -- Line: 686, Name: build
            -- upvalues: u42 (copy), make (copy), u51 (copy), Kit (copy)
            local v145 = u42;
            v145.Tries = v145.Tries + 1;
            local success, result = pcall(make, p144);

            if not success then
                warn("[JBS UI] shop bundle view: " .. tostring(result));
            end;

            local v146 = Kit.LowGraphics();

            if not v146 then
                if u42.Tries >= 3 then
                    local v147;

                    if u42.Preview == nil then
                        v147 = false;
                    else
                        v147 = u42.Preview.DevState().Model == true;
                    end;

                    v146 = not v147 and u42.Next == nil;
                else
                    v146 = false;
                end;
            end;

            u51.Visible = v146;

            if success then
                success = result == true;
            end;

            return success;
        end,

        clock = os.clock,
        lean = u83,
        after = u86,
        keep = u42.Keep
    });

    local function pump(p148, u149) -- Line: 703
        -- upvalues: u42 (copy), RunService (ref), u2 (ref), u44 (copy), Kit (copy), resume (copy), u87 (ref), u7 (ref)
        local v150 = u42;
        v150.Pump = v150.Pump + 1;
        local Pump = u42.Pump;
        u42.Running = true;

        local function steps() -- Line: 707
            -- upvalues: u149 (copy), RunService (ref), u42 (ref), Pump (copy), u2 (ref), u44 (ref), Kit (ref), resume (ref), u87 (ref), u7 (ref)
            for i = 1, u149 or 0 do
                RunService.Heartbeat:Wait();

                if u42.Pump ~= Pump then
                    return;
                end;

                local _ = i;
            end;

            while u42.Pump == Pump do
                if not u42.Live then
                    local v151 = u42.Open and u42.Near and not u2.IsOpen();

                    if v151 and (u44.Visible and not Kit.LowGraphics()) then
                        local success, result = pcall(resume);

                        if not success then
                            warn("[JBS UI] shop bundle view: " .. tostring(result));
                        end;
                    end;
                end;

                local success, result = pcall(u87.Step, os.clock());

                if not success then
                    warn("[JBS UI] shop bundle view: " .. tostring(result));

                    return;
                end;

                if result == "Stop" or result == "Done" then
                    return;
                end;

                task.wait(u7.WAITS[result] or 0);
            end;
        end;

        task.delay(p148 or 0, function() -- Line: 732
            -- upvalues: steps (copy), u42 (ref), Pump (copy)
            steps();

            if u42.Pump == Pump then
                u42.Running = false;
            end;
        end);
    end;

    local function prepared() -- Line: 740
        -- upvalues: LocalPlayer (copy), u35 (copy), State (copy)
        local Character = LocalPlayer.Character;
        local Settings = u35.Settings;
        local v152;

        if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or State.Profile == nil) then
            v152 = false;
        else
            v152 = Settings == nil and true or (Settings.IsLoaded == nil and true or Settings.IsLoaded());
        end;

        return v152;
    end;

    local function soon(p153) -- Line: 753
        -- upvalues: u42 (copy), LocalPlayer (copy), u35 (copy), State (copy), u87 (ref), pump (copy), u85 (copy)
        local v154 = u42;
        v154.Soon = v154.Soon + 1;
        u42.Waiting = true;
        u42.Mark = u42.Mark or p153 == true;
        local v155 = u42;
        v155.Pump = v155.Pump + 1;
        u42.Running = false;
        local Soon = u42.Soon;
        task.delay(4, function() -- Line: 760
            -- upvalues: u42 (ref), Soon (copy), LocalPlayer (ref), u35 (ref), State (ref), u87 (ref), pump (ref), u85 (ref)
            local os_clock_ret = os.clock();

            while u42.Soon == Soon do
                local Character = LocalPlayer.Character;
                local Settings = u35.Settings;
                local v156;

                if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or State.Profile == nil) then
                    v156 = false;
                else
                    v156 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                end;

                if v156 or os.clock() - os_clock_ret >= 30 then
                    break;
                end;

                task.wait(1);
            end;

            if u42.Soon == Soon then
                u42.Waiting = false;

                if u42.Mark and not u87.Primed then
                    u87.Mark(os.clock());
                end;

                u42.Mark = false;

                if u42.Keep then
                    pump(0, u85);
                else
                    local success, result = pcall(function() -- Line: 657
                        -- upvalues: State (ref)
                        local v157;

                        if type(State.Session) == "function" then
                            v157 = State.Session() ~= nil;
                        else
                            v157 = false;
                        end;

                        local v158;

                        if type(State.MyState) == "function" then
                            v158 = State.MyState() == "Practice";
                        else
                            v158 = false;
                        end;

                        return not v157 and not v158;
                    end);

                    if success then
                        success = result == true;
                    end;

                    if success then
                        pump(0, u85);
                    else
                        local v159;

                        if u42.Preview == nil then
                            v159 = false;
                        else
                            v159 = u42.Preview.DevState().Model == true;
                        end;

                        if not v159 then
                            pump(0, u85);
                        end;
                    end;
                end;
            end;
        end);
    end;

    local function kitsWait() -- Line: 782
        -- upvalues: u42 (copy)
        u42.KitsWait = os.clock() + 4;
    end;

    local function wake() -- Line: 790
        -- upvalues: u42 (copy), u87 (ref), State (copy), LocalPlayer (copy), u35 (copy), pump (copy), u85 (copy)
        u42.KitsWait = os.clock() + 4;

        if u87.Mode() == nil then
            return;
        end;

        if not u42.Keep then
            local success, result = pcall(function() -- Line: 657
                -- upvalues: State (ref)
                local v160;

                if type(State.Session) == "function" then
                    v160 = State.Session() ~= nil;
                else
                    v160 = false;
                end;

                local v161;

                if type(State.MyState) == "function" then
                    v161 = State.MyState() == "Practice";
                else
                    v161 = false;
                end;

                return not v160 and not v161;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                return;
            end;
        end;

        if not u87.Primed then
            u87.Mark(os.clock() + 4);
        end;

        local v162 = u42;
        v162.Soon = v162.Soon + 1;
        u42.Waiting = true;
        u42.Mark = u42.Mark or true;
        local v163 = u42;
        v163.Pump = v163.Pump + 1;
        u42.Running = false;
        local Soon = u42.Soon;
        task.delay(4, function() -- Line: 760
            -- upvalues: u42 (ref), Soon (copy), LocalPlayer (ref), u35 (ref), State (ref), u87 (ref), pump (ref), u85 (ref)
            local os_clock_ret = os.clock();

            while u42.Soon == Soon do
                local Character = LocalPlayer.Character;
                local Settings = u35.Settings;
                local v164;

                if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or State.Profile == nil) then
                    v164 = false;
                else
                    v164 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                end;

                if v164 or os.clock() - os_clock_ret >= 30 then
                    break;
                end;

                task.wait(1);
            end;

            if u42.Soon == Soon then
                u42.Waiting = false;

                if u42.Mark and not u87.Primed then
                    u87.Mark(os.clock());
                end;

                u42.Mark = false;

                if u42.Keep then
                    pump(0, u85);
                else
                    local success, result = pcall(function() -- Line: 657
                        -- upvalues: State (ref)
                        local v165;

                        if type(State.Session) == "function" then
                            v165 = State.Session() ~= nil;
                        else
                            v165 = false;
                        end;

                        local v166;

                        if type(State.MyState) == "function" then
                            v166 = State.MyState() == "Practice";
                        else
                            v166 = false;
                        end;

                        return not v165 and not v166;
                    end);

                    if success then
                        success = result == true;
                    end;

                    if success then
                        pump(0, u85);
                    else
                        local v167;

                        if u42.Preview == nil then
                            v167 = false;
                        else
                            v167 = u42.Preview.DevState().Model == true;
                        end;

                        if not v167 then
                            pump(0, u85);
                        end;
                    end;
                end;
            end;
        end);
    end;

    local function update() -- Line: 800
        -- upvalues: Kit (copy), u44 (copy), letGo (copy), u51 (copy), u42 (copy), u2 (ref), hold (copy), resume (copy), State (copy), pump (copy), Theme (copy), u85 (copy)
        if Kit.LowGraphics() or not u44.Visible then
            letGo();

            return;
        end;

        local v168 = Kit.LowGraphics();

        if not v168 then
            if u42.Tries >= 3 then
                local v169;

                if u42.Preview == nil then
                    v169 = false;
                else
                    v169 = u42.Preview.DevState().Model == true;
                end;

                v168 = not v169 and u42.Next == nil;
            else
                v168 = false;
            end;
        end;

        u51.Visible = v168;
        local v170 = u42.Open and u42.Near and not u2.IsOpen();

        if not v170 then
            if u42.Open or u42.Keep then
                hold();

                return;
            end;

            letGo();

            return;
        end;

        local v171;

        if u42.Preview == nil then
            v171 = false;
        else
            v171 = u42.Preview.DevState().Model == true;
        end;

        if v171 and not u42.Live then
            local success, result = pcall(resume);

            if not success then
                warn("[JBS UI] shop bundle view: " .. tostring(result));
            end;
        end;

        if u42.Waiting then
            return;
        end;

        if not u42.Keep then
            local v172;

            if u42.Preview == nil then
                v172 = false;
            else
                v172 = u42.Preview.DevState().Model == true;
            end;

            if v172 then
                local success, result = pcall(function() -- Line: 657
                    -- upvalues: State (ref)
                    local v173;

                    if type(State.Session) == "function" then
                        v173 = State.Session() ~= nil;
                    else
                        v173 = false;
                    end;

                    local v174;

                    if type(State.MyState) == "function" then
                        v174 = State.MyState() == "Practice";
                    else
                        v174 = false;
                    end;

                    return not v173 and not v174;
                end);

                if success then
                    success = result == true;
                end;

                if not success then
                    return;
                end;
            end;
        end;

        pump(Theme.Motion.Open * 0.8, u85);
    end;

    local function motion() -- Line: 841
        -- upvalues: u42 (copy), u44 (copy), Kit (copy), u2 (ref), TouchEnabled (copy), TweenService (ref), u47 (copy), u49 (copy), Theme (copy)
        u42.MoveRun = (u42.MoveRun or 0) + 1;
        local MoveRun = u42.MoveRun;
        local v175 = u42.Open and u42.Near and (u44.Visible and not Kit.Reduced()) and not u2.IsOpen();

        if u42.Sticker then
            u42.Sticker.Set(v175);
        end;

        if u42.Horn and not TouchEnabled then
            u42.Horn:SetSpin(v175);
        end;

        if not v175 then
            if u42.EdgeTurn then
                u42.EdgeTurn:Pause();
            end;

            return;
        end;

        u42.EdgeTurn = u42.EdgeTurn or TweenService:Create(u47, TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
            Rotation = 380
        });
        u42.EdgeTurn:Play();
        task.spawn(function() -- Line: 855
            -- upvalues: u42 (ref), MoveRun (copy), u49 (ref), Kit (ref), Theme (ref)
            while u42.MoveRun == MoveRun do
                task.wait(1.6);

                if u42.MoveRun ~= MoveRun then
                    break;
                end;

                local v176 = os.clock() / 2;
                local v177 = MoveRun + math.floor(v176);
                local v178 = { u49.Glints[v177 % #u49.Glints + 1], u49.Glints[(v177 + 3) % #u49.Glints + 1] };

                for _, v in v178 do
                    Kit.tween(v, Theme.Motion.Short, {
                        Scale = 1.6
                    }, Theme.Motion.EaseBack);
                end;

                task.wait(0.35);

                for _, v in v178 do
                    Kit.tween(v, Theme.Motion.Page, {
                        Scale = 1
                    });
                end;
            end;
        end);
    end;

    function u42.SetOpen(p179) -- Line: 876
        -- upvalues: u42 (copy), owned (copy), wanted (copy), u87 (ref), u2 (ref), update (copy), motion (copy)
        if u42.Open ~= p179 then
            u42.Open = p179;

            if p179 then
                u42.HideOwned = owned();
                local v180;

                if u42.Made == nil or (u42.Made ~= wanted().Key or u42.Preview == nil) then
                    v180 = false;
                else
                    v180 = u42.Preview.DevState().Model == true;
                end;

                if not v180 then
                    u42.Tries = 0;
                    u42.TryKey = nil;
                    u87.RetryAt[1] = nil;
                end;

                u42.Refresh();
            else
                u2.Close(u42);
            end;

            update();
            motion();
        end;
    end;

    function u42.SetNear(p181) -- Line: 895
        -- upvalues: u42 (copy), update (copy), motion (copy)
        if u42.Near ~= p181 then
            u42.Near = p181;
            update();
            motion();
        end;
    end;

    u2.OnChange(function() -- Line: 903
        -- upvalues: u42 (copy), update (copy), motion (copy)
        if u42.Open then
            update();
            motion();
        end;
    end);

    local function reloaded() -- Line: 912
        -- upvalues: u42 (copy), wake (copy)
        local v182 = u42;
        v182.Gen = v182.Gen + 1;
        wake();
    end;

    LocalPlayer.CharacterAppearanceLoaded:Connect(reloaded);
    LocalPlayer:GetAttributeChangedSignal("JBS_BodyApplied"):Connect(reloaded);
    LocalPlayer:GetAttributeChangedSignal("JBS_Cut"):Connect(wake);

    if RunService:IsStudio() then
        u44:GetAttributeChangedSignal("DevStale"):Connect(function() -- Line: 924
            -- upvalues: u44 (copy), u42 (copy), wake (copy)
            if u44:GetAttribute("DevStale") ~= nil then
                u44:SetAttribute("DevStale", nil);
                local v183 = u42;
                v183.Gen = v183.Gen + 1;
                wake();
            end;
        end);
    end;

    local function check() -- Line: 938
        -- upvalues: u42 (copy), Kit (copy), u87 (ref), State (copy), u7 (ref), wanted (copy), LocalPlayer (copy), u35 (copy), pump (copy), u85 (copy)
        u42.KitsWait = os.clock() + 4;

        if u42.Waiting or (Kit.LowGraphics() or u87.Mode() == nil) then
            return;
        end;

        if u42.Running then
            return;
        end;

        if not u42.Keep then
            local success, result = pcall(function() -- Line: 657
                -- upvalues: State (ref)
                local v184;

                if type(State.Session) == "function" then
                    v184 = State.Session() ~= nil;
                else
                    v184 = false;
                end;

                local v185;

                if type(State.MyState) == "function" then
                    v185 = State.MyState() == "Practice";
                else
                    v185 = false;
                end;

                return not v184 and not v185;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                return;
            end;
        end;

        local Needs = u7.Needs;
        local v186 = {};
        local v187;

        if u42.Preview == nil then
            v187 = false;
        else
            v187 = u42.Preview.DevState().Model == true;
        end;

        local v188;

        if v187 then
            v188 = u42.Made;
        else
            v188 = nil;
        end;

        v186.Key = v188;
        v186.NextKey = u42.NextKey;
        v186.TryKey = u42.TryKey;
        v186.Tries = u42.Tries;

        if Needs(v186, wanted().Key) then
            local v189 = u42;
            v189.Soon = v189.Soon + 1;
            u42.Waiting = true;
            u42.Mark = u42.Mark or false;
            local v190 = u42;
            v190.Pump = v190.Pump + 1;
            u42.Running = false;
            local Soon = u42.Soon;
            task.delay(4, function() -- Line: 760
                -- upvalues: u42 (ref), Soon (copy), LocalPlayer (ref), u35 (ref), State (ref), u87 (ref), pump (ref), u85 (ref)
                local os_clock_ret = os.clock();

                while u42.Soon == Soon do
                    local Character = LocalPlayer.Character;
                    local Settings = u35.Settings;
                    local v191;

                    if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or State.Profile == nil) then
                        v191 = false;
                    else
                        v191 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                    end;

                    if v191 or os.clock() - os_clock_ret >= 30 then
                        break;
                    end;

                    task.wait(1);
                end;

                if u42.Soon == Soon then
                    u42.Waiting = false;

                    if u42.Mark and not u87.Primed then
                        u87.Mark(os.clock());
                    end;

                    u42.Mark = false;

                    if u42.Keep then
                        pump(0, u85);
                    else
                        local success, result = pcall(function() -- Line: 657
                            -- upvalues: State (ref)
                            local v192;

                            if type(State.Session) == "function" then
                                v192 = State.Session() ~= nil;
                            else
                                v192 = false;
                            end;

                            local v193;

                            if type(State.MyState) == "function" then
                                v193 = State.MyState() == "Practice";
                            else
                                v193 = false;
                            end;

                            return not v192 and not v193;
                        end);

                        if success then
                            success = result == true;
                        end;

                        if success then
                            pump(0, u85);
                        else
                            local v194;

                            if u42.Preview == nil then
                                v194 = false;
                            else
                                v194 = u42.Preview.DevState().Model == true;
                            end;

                            if not v194 then
                                pump(0, u85);
                            end;
                        end;
                    end;
                end;
            end);
        end;
    end;

    State.ProfileChanged:Connect(check);
    State.SessionChanged:Connect(function() -- Line: 954
        -- upvalues: u87 (ref), u42 (copy), check (copy)
        if not u87.Primed then
            u87.Loud(os.clock(), u42.Waiting or os.clock() < u42.KitsWait);
        end;

        check();
    end);

    local function graphics() -- Line: 963
        -- upvalues: u42 (copy), update (copy), Kit (copy), letGo (copy), u87 (ref), LocalPlayer (copy), u35 (copy), State (copy), pump (copy), u85 (copy)
        if u42.Open then
            update();

            return;
        end;

        if Kit.LowGraphics() then
            letGo();

            return;
        end;

        u42.KitsWait = os.clock() + 4;

        if u42.Keep and not (u87.Primed or u42.Waiting) then
            local v195 = u42;
            v195.Soon = v195.Soon + 1;
            u42.Waiting = true;
            u42.Mark = u42.Mark or true;
            local v196 = u42;
            v196.Pump = v196.Pump + 1;
            u42.Running = false;
            local Soon = u42.Soon;
            task.delay(4, function() -- Line: 760
                -- upvalues: u42 (ref), Soon (copy), LocalPlayer (ref), u35 (ref), State (ref), u87 (ref), pump (ref), u85 (ref)
                local os_clock_ret = os.clock();

                while u42.Soon == Soon do
                    local Character = LocalPlayer.Character;
                    local Settings = u35.Settings;
                    local v197;

                    if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or State.Profile == nil) then
                        v197 = false;
                    else
                        v197 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                    end;

                    if v197 or os.clock() - os_clock_ret >= 30 then
                        break;
                    end;

                    task.wait(1);
                end;

                if u42.Soon == Soon then
                    u42.Waiting = false;

                    if u42.Mark and not u87.Primed then
                        u87.Mark(os.clock());
                    end;

                    u42.Mark = false;

                    if u42.Keep then
                        pump(0, u85);
                    else
                        local success, result = pcall(function() -- Line: 657
                            -- upvalues: State (ref)
                            local v198;

                            if type(State.Session) == "function" then
                                v198 = State.Session() ~= nil;
                            else
                                v198 = false;
                            end;

                            local v199;

                            if type(State.MyState) == "function" then
                                v199 = State.MyState() == "Practice";
                            else
                                v199 = false;
                            end;

                            return not v198 and not v199;
                        end);

                        if success then
                            success = result == true;
                        end;

                        if success then
                            pump(0, u85);
                        else
                            local v200;

                            if u42.Preview == nil then
                                v200 = false;
                            else
                                v200 = u42.Preview.DevState().Model == true;
                            end;

                            if not v200 then
                                pump(0, u85);
                            end;
                        end;
                    end;
                end;
            end);
        end;
    end;

    if u35.Settings and u35.Settings.Changed then
        u35.Settings.Changed:Connect(function(p201, p202) -- Line: 976
            -- upvalues: graphics (copy)
            if type(p202) ~= "table" or (p202.AudienceEffects or (p202.ReducedEffects or p202.LowDetail)) then
                graphics();
            end;
        end);
    end;

    pcall(function() -- Line: 983
        -- upvalues: graphics (copy)
        UserSettings():GetService("UserGameSettings"):GetPropertyChangedSignal("SavedQualityLevel"):Connect(graphics);
    end);

    if u42.Keep then
        u42.KitsWait = os.clock() + 4;
        u42.Soon = u42.Soon + 1;
        u42.Waiting = true;
        u42.Mark = u42.Mark or true;
        u42.Pump = u42.Pump + 1;
        u42.Running = false;
        local Soon = u42.Soon;
        task.delay(4, function() -- Line: 760
            -- upvalues: u42 (copy), Soon (copy), LocalPlayer (copy), u35 (copy), State (copy), u87 (ref), pump (copy), u85 (copy)
            local os_clock_ret = os.clock();

            while u42.Soon == Soon do
                local Character = LocalPlayer.Character;
                local Settings = u35.Settings;
                local v203;

                if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or State.Profile == nil) then
                    v203 = false;
                else
                    v203 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
                end;

                if v203 or os.clock() - os_clock_ret >= 30 then
                    break;
                end;

                task.wait(1);
            end;

            if u42.Soon == Soon then
                u42.Waiting = false;

                if u42.Mark and not u87.Primed then
                    u87.Mark(os.clock());
                end;

                u42.Mark = false;

                if u42.Keep then
                    pump(0, u85);
                else
                    local success, result = pcall(function() -- Line: 657
                        -- upvalues: State (ref)
                        local v204;

                        if type(State.Session) == "function" then
                            v204 = State.Session() ~= nil;
                        else
                            v204 = false;
                        end;

                        local v205;

                        if type(State.MyState) == "function" then
                            v205 = State.MyState() == "Practice";
                        else
                            v205 = false;
                        end;

                        return not v204 and not v205;
                    end);

                    if success then
                        success = result == true;
                    end;

                    if success then
                        pump(0, u85);
                    else
                        local v206;

                        if u42.Preview == nil then
                            v206 = false;
                        else
                            v206 = u42.Preview.DevState().Model == true;
                        end;

                        if not v206 then
                            pump(0, u85);
                        end;
                    end;
                end;
            end;
        end);
    end;

    function u42.Enter() -- Line: 993
        -- upvalues: Kit (copy), u45 (copy), Theme (copy)
        if Kit.Reduced() then
            return;
        end;

        u45.Lift.Scale = 0.96;
        Kit.tween(u45.Lift, Theme.Motion.Long, {
            Scale = 1
        }, Theme.Motion.EaseBack);
    end;

    function u42.Layout(p207, p208, p209) -- Line: 1002
        -- upvalues: Kit (copy), u44 (copy), u42 (copy), u54 (copy), u70 (copy), u52 (copy), u56 (copy), u50 (copy), u53 (copy), u72 (copy), u71 (copy), u49 (copy), u55 (copy), u69 (copy)
        local math_max_ret = math.max(54, Kit.MinTouch);
        local math_max_ret2 = math.max(40, Kit.MinTouch);
        u44.Size = UDim2.new(1, 0, 0, p209);
        local v210 = p207 < 560;
        local v211 = u42.Sticker and 46 or 10;
        local v212 = not v210;

        if v212 then
            if p209 >= 112 then
                v212 = v211 <= p209 - 16 - math.max(math_max_ret, 60) - 8 - math_max_ret2;
            else
                v212 = false;
            end;
        end;

        local v213 = not v210 and not v212;
        u54.Visible = not v210 and not v213;
        u70.Visible = v210 or v213;
        u42.Wide = not (v210 or v213) and p207 >= 860;
        u52.Visible = u42.Wide;
        local v214;

        if v210 then
            v214 = u56[1] .. " · " .. u56[2] .. "\n" .. u56[3] .. "\n" .. u56[4];
        else
            v214 = table.concat(u56, " · ");
        end;

        u70.Text = v214;

        if v210 then
            local math_max_ret3 = math.max(48, Kit.MinTouch);
            local v215 = p209 - math_max_ret3 - 18;
            local math_clamp_ret = math.clamp(p207 * 0.36, 92, 150);
            local math_floor_ret = math.floor(math_clamp_ret);
            local UDim2_fromOffset_ret = UDim2.fromOffset(8, 6);
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(math_floor_ret, v215);
            u50.Position = UDim2_fromOffset_ret;
            u50.Size = UDim2_fromOffset_ret2;
            local v216 = u42.Sticker and 24 or 0;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(math_floor_ret + 16, v216 + 12);
            local UDim2_new_ret = UDim2.new(1, -(math_floor_ret + 28), 0, 28);
            u53.Position = UDim2_fromOffset_ret3;
            u53.Size = UDim2_new_ret;
            Kit.minText(u53, 24);
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(math_floor_ret + 16, v216 + 42);
            local UDim2_new_ret2 = UDim2.new(1, -(math_floor_ret + 28), 0, v215 - 38 - v216);
            u70.Position = UDim2_fromOffset_ret4;
            u70.Size = UDim2_new_ret2;
            u70.TextYAlignment = Enum.TextYAlignment.Top;
            Kit.minText(u70, 15);
            local math_clamp_ret2 = math.clamp((p207 - 24) * 0.32, 96, 170);
            local math_floor_ret2 = math.floor(math_clamp_ret2);
            local UDim2_new_ret3 = UDim2.new(0, 12, 1, -(math_max_ret3 + 10));
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(math_floor_ret2, math_max_ret3);
            u72.Position = UDim2_new_ret3;
            u72.Size = UDim2_fromOffset_ret5;
            Kit.minText(u72.Label, 19);
            local UDim2_new_ret4 = UDim2.new(0, math_floor_ret2 + 12 + 8, 1, -(math_max_ret3 + 10));
            local UDim2_new_ret5 = UDim2.new(1, -(math_floor_ret2 + 24 + 8), 0, math_max_ret3);
            u71.Position = UDim2_new_ret4;
            u71.Size = UDim2_new_ret5;
            Kit.minText(u71.Label, 19);
            u49.Rays.Position = UDim2.fromScale((math_floor_ret / 2 + 8) / p207, 0.36);
        else
            local v217;

            if v213 then
                v217 = math.clamp(p207 * 0.2, 96, 150);
            else
                v217 = math.clamp(p207 * 0.25, 160, 290);
            end;

            local math_floor_ret = math.floor(v217);
            local math_clamp_ret = math.clamp(p207 * 0.21, 140, 230);
            local math_floor_ret2 = math.floor(math_clamp_ret);
            local v218 = math_floor_ret + (v213 and 18 or 26);
            local v219 = math_floor_ret2 + (v213 and 24 or 36);
            local UDim2_fromOffset_ret = UDim2.fromOffset(v213 and 6 or 12, 5);
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(math_floor_ret, p209 - 10);
            u50.Position = UDim2_fromOffset_ret;
            u50.Size = UDim2_fromOffset_ret2;

            if v213 then
                local math_min_ret = math.min(math_max_ret, p209 - 34);
                local math_clamp_ret2 = math.clamp(p207 * 0.14, 96, 150);
                local math_floor_ret3 = math.floor(math_clamp_ret2);
                local UDim2_fromOffset_ret3 = UDim2.fromOffset(v218, 8);
                local UDim2_new_ret = UDim2.new(1, -(v218 + v219), 0, 30);
                u53.Position = UDim2_fromOffset_ret3;
                u53.Size = UDim2_new_ret;
                Kit.minText(u53, 25);
                local UDim2_fromOffset_ret4 = UDim2.fromOffset(v218, 38);
                local UDim2_new_ret2 = UDim2.new(1, -(v218 + v219 + math_floor_ret3 + 8), 0, p209 - 44);
                u70.Position = UDim2_fromOffset_ret4;
                u70.Size = UDim2_new_ret2;
                u70.TextYAlignment = Enum.TextYAlignment.Center;
                Kit.minText(u70, 14);
                local UDim2_new_ret3 = UDim2.new(1, -(math_floor_ret2 + 10), 1, -(math_min_ret + 8));
                local UDim2_fromOffset_ret5 = UDim2.fromOffset(math_floor_ret2, math_min_ret);
                u71.Position = UDim2_new_ret3;
                u71.Size = UDim2_fromOffset_ret5;
                Kit.minText(u71.Label, 18);
                local UDim2_new_ret4 = UDim2.new(1, -(math_floor_ret2 + 18 + math_floor_ret3), 1, -(math_min_ret + 8));
                local UDim2_fromOffset_ret6 = UDim2.fromOffset(math_floor_ret3, math_min_ret);
                u72.Position = UDim2_new_ret4;
                u72.Size = UDim2_fromOffset_ret6;
                Kit.minText(u72.Label, 18);
            else
                if u42.Wide then
                    local math_min_ret = math.min(p209 - 20, 130);
                    local math_floor_ret3 = math.floor(math_min_ret);
                    local UDim2_fromOffset_ret3 = UDim2.fromOffset(v218 - 6, (math.floor((p209 - math_floor_ret3) / 2)));
                    local UDim2_fromOffset_ret4 = UDim2.fromOffset(math_floor_ret3, math_floor_ret3);
                    u52.Position = UDim2_fromOffset_ret3;
                    u52.Size = UDim2_fromOffset_ret4;
                    v218 = v218 + (math_floor_ret3 + 10);
                end;

                local UDim2_fromOffset_ret3 = UDim2.fromOffset(v218, 12);
                local UDim2_new_ret = UDim2.new(1, -(v218 + v219), 0, 46);
                u53.Position = UDim2_fromOffset_ret3;
                u53.Size = UDim2_new_ret;
                Kit.minText(u53, 42);
                local v220 = p207 - v218 - v219;
                local v221 = p209 - 64 - 14;
                local v222 = (v220 - 24) / 4 >= 132 and 1 or 2;
                local math_min_ret = math.min((v221 - (v222 - 1) * 6) / v222, 46);
                local math_floor_ret3 = math.floor(math_min_ret);
                local v223 = 4 / v222;
                local UDim2_fromOffset = UDim2.fromOffset;
                local v224 = math.max(0, v221 - v222 * math_floor_ret3 - (v222 - 1) * 6) / 2;
                local v225 = UDim2_fromOffset(v218, math.floor(v224) + 64);
                local UDim2_fromOffset_ret4 = UDim2.fromOffset(v220, v222 * math_floor_ret3 + (v222 - 1) * 6);
                u54.Position = v225;
                u54.Size = UDim2_fromOffset_ret4;
                u55.CellSize = UDim2.fromOffset(math.floor((v220 - (v223 - 1) * 8) / v223), math_floor_ret3);

                for _, v in u69 do
                    local Word = v.Word;
                    local Word2 = v.Word;
                    local UDim2_fromOffset_ret5 = UDim2.fromOffset(math.floor(math_floor_ret3 * 0.78) + 6, 0);
                    local UDim2_new_ret2 = UDim2.new(1, -(math.floor(math_floor_ret3 * 0.78) + 6), 1, 0);
                    Word.Position = UDim2_fromOffset_ret5;
                    Word2.Size = UDim2_new_ret2;
                    Kit.minText(v.Word, math_floor_ret3 >= 40 and 17 or 15);
                end;

                local math_max_ret3 = math.max(math_max_ret, 60);
                local UDim2_new_ret2 = UDim2.new(1, -(math_floor_ret2 + 18), 1, -(math_max_ret3 + 16));
                local UDim2_fromOffset_ret5 = UDim2.fromOffset(math_floor_ret2, math_max_ret3);
                u71.Position = UDim2_new_ret2;
                u71.Size = UDim2_fromOffset_ret5;
                Kit.minText(u71.Label, 23);
                local UDim2_new_ret3 = UDim2.new(1, -(math_floor_ret2 + 18), 1, -(math_max_ret3 + 16 + 8 + math_max_ret2));
                local UDim2_fromOffset_ret6 = UDim2.fromOffset(math_floor_ret2, math_max_ret2);
                u72.Position = UDim2_new_ret3;
                u72.Size = UDim2_fromOffset_ret6;
                Kit.minText(u72.Label, 18);
            end;

            u49.Rays.Position = UDim2.fromScale((math_floor_ret / 2 + 12) / p207, 0.5);
        end;

        u49.Lamp.Position = u49.Rays.Position;

        for _, v in u49.Glints do
            v.Parent.Visible = not (v210 or v213) or v.Parent.Position.X.Scale < 0.1;
        end;

        u42.Placed = {
            Portrait = v210,
            Over = v212,
            Tight = v213
        };
        u42.Refresh();
    end;

    function u42.DevState() -- Line: 1101
        -- upvalues: u42 (copy), wanted (copy), u44 (copy), u2 (ref), owned (copy), u39 (copy), u38 (copy), u87 (ref), u85 (copy), u86 (copy), u83 (copy), Plan (ref), u51 (copy), u72 (copy)
        local v226 = u42.Placed or {};
        local v227 = wanted();
        local Key = v227.Key;
        local v228 = {
            Visible = u44.Visible,
            Open = u42.Open,
            Near = u42.Near,
            Live = u42.Live,
            Covered = u2.IsOpen()
        };
        local v229;

        if u42.EdgeTurn == nil then
            v229 = false;
        else
            v229 = u42.EdgeTurn.PlaybackState == Enum.PlaybackState.Playing;
        end;

        v228.Moving = v229;
        v228.Act = owned() and "Owned" or (u39.Id == 0 and (u38 and "Test" or "None") or "Buy");
        v228.Owned = owned();
        v228.Size = tostring(u44.AbsoluteSize);
        local v230 = u42.Preview and u42.Preview.DevState();
        v228.Avatar = v230;
        v228.Keep = u42.Keep;
        local v231;

        if u42.Preview == nil then
            v231 = false;
        else
            v231 = u42.Preview.DevState().Model == true;
        end;

        v228.Kept = v231;
        v228.Made = u42.Made;
        v228.Want = Key;
        v228.Cut = v227.Cut;
        local v232;

        if u42.Made == nil then
            v232 = false;
        else
            v232 = u42.Made ~= Key;
        end;

        v228.Stale = v232;
        local v233;

        if u42.Made == nil or (u42.Made ~= wanted().Key or u42.Preview == nil) then
            v233 = false;
        else
            v233 = u42.Preview.DevState().Model == true;
        end;

        v228.Current = v233;
        v228.Gen = u42.Gen;
        v228.Tries = u42.Tries;
        v228.Waiting = u42.Waiting;
        v228.Mode = u87.Mode();
        v228.Primed = u87.Primed;
        v228.Builds = u87.Builds;
        local v234 = u42.Next and u42.Next.DevState();
        v228.Posing = v234;
        v228.NextKey = u42.NextKey;
        v228.Spare = u42.Spare ~= nil;
        local v235 = u42.Next and tostring(u42.Next.Frame.AbsoluteSize);
        v228.PosingSize = v235;
        v228.Running = u42.Running;
        v228.Frames = u85;
        v228.After = u86;
        v228.Lean = u83;
        local v236;

        if u87.Primed or not u87.LoudAt then
            v236 = nil;
        else
            local v237 = (u87.LoudAt + Plan.QUIET_FOR - os.clock()) * 10 + 0.5;
            local v238 = math.floor(v237) / 10;
            v236 = math.max(0, v238);
        end;

        v228.HoldLeft = v236;
        v228.Emblem = u51.Visible;
        v228.Horn = u42.Horn ~= nil and ({
            Inst = u42.Horn.Inst,
            Live = u42.Horn.Live == true
        } or nil) or nil;
        v228.View = u72.Visible and u72.Label.Text or nil;
        v228.ViewPlace = v226.Portrait and "Row" or (v226.Over and "Over" or (v226.Tight and "Beside" or nil));
        v228.Viewer = u2.DevState();

        return v228;
    end;

    u42.Refresh();

    return u42;
end;

return v5;