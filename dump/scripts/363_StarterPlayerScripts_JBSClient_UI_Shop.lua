-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local MarketplaceService = game:GetService("MarketplaceService");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local TextService = game:GetService("TextService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Products = require(Shared.Products);
local ShopArt = require(script.Parent:WaitForChild("ShopArt"));
local ShopFeature = require(script.Parent:WaitForChild("ShopFeature"));
local ShopBundle = require(script.Parent:WaitForChild("ShopBundle"));
local ShopKits = require(script.Parent:WaitForChild("ShopKits"));
local ShopSongs = require(script.Parent:WaitForChild("ShopSongs"));
local Encore = require(script.Parent:WaitForChild("Encore"));
local Duet = require(script.Parent:WaitForChild("Duet"));
local ImprovPreview = require(script.Parent:WaitForChild("ImprovPreview"));
local u1 = {};
local u2 = require(Shared:WaitForChild("Season")).Xmas and { {
        Id = "Looks",
        Text = "Looks"
    }, {
        Id = "Moments",
        Text = "Stage Moments"
    }, {
        Id = "Passes",
        Text = "Passes"
    }, {
        Id = "Requests",
        Text = "Song Requests"
    } } or { {
        Id = "Moments",
        Text = "Stage Moments"
    }, {
        Id = "Passes",
        Text = "Passes"
    }, {
        Id = "Looks",
        Text = "Looks"
    }, {
        Id = "Requests",
        Text = "Song Requests"
    } };
local u3 = {
    Currency = "Passes",
    Featured = "Looks"
};
local u4 = {
    Queued = "Queued",
    Scheduled = "Scheduled"
};

local function agoText(p5) -- Line: 52
    if type(p5) ~= "number" then
        return "";
    end;

    local v6 = os.time() - p5;
    local math_max_ret = math.max(0, v6);

    if math_max_ret < 90 then
        return "just now";
    end;

    if math_max_ret < 3600 then
        return string.format("%d min ago", math_max_ret // 60);
    end;

    if math_max_ret < 86400 then
        return string.format("%d h ago", math_max_ret // 3600);
    end;

    return string.format("%d days ago", math_max_ret // 86400);
end;

local function statusLine(p7, p8) -- Line: 68
    -- upvalues: agoText (copy), u4 (copy)
    local v9;

    if p8 then
        v9 = p8.State;
    else
        v9 = p8;
    end;

    if v9 == "Delivered" and p7 == 0 then
        return "Delivered " .. agoText(p8.DeliveredAt);
    end;

    if p7 > 0 and (v9 == "Queued" or v9 == "Scheduled") then
        return string.format("Saved: %d · %s", p7, u4[v9]);
    end;

    if p7 > 0 and (p8 and p8.Awaiting) then
        return string.format("Saved: %d · waiting for %s", p7, p8.Awaiting);
    end;

    if p7 > 0 and (p8 and p8.NeedsChair) then
        return string.format("Saved: %d · take a chair to queue", p7);
    end;

    return p7 <= 0 and "" or string.format("Saved: %d", p7);
end;

local u10 = {
    ImprovPass = "On stage and in practice",
    VIP = "+1,750 Jazz Cash, 2 Featured Encores, Gold Nametag, Gold Swirl Instrument Finish, +50% Jazz Cash, Lounge Access",
    Throwables = "8 exclusive animated throwables",
    GuaranteedSolo = "Yours in a coming song",
    FeaturedEncore = "Everyone watches you feature in a full song!",
    FeaturedDuet = "Feature in a full song with a friend!"
};
local u11 = {
    VIP = 1,
    ImprovPass = 2,
    Throwables = 3
};
local u12 = { "GuaranteedSolo", "FeaturedEncore", "FeaturedDuet" };
local Color3_new_ret = Color3.new(1, 1, 1);

function u1.Pending(p13, u14, p15, u16) -- Line: 107
    local Kit = p13.Kit;

    if u14:GetAttribute("Pending") then
        return nil;
    end;

    u14:SetAttribute("Pending", true);
    local Text = u14.Label.Text;
    Kit.setButtonText(u14, "…");
    local success, result = pcall(p15);
    task.delay(0.8, function() -- Line: 116
        -- upvalues: u14 (copy), Kit (copy), Text (copy), u16 (copy)
        u14:SetAttribute("Pending", nil);

        if u14.Label.Text == "…" then
            Kit.setButtonText(u14, Text);
        end;

        if u16 then
            u16();
        end;
    end);

    if success then
        if result and (not result.ok and result.err) then
            p13.Toast(result.err, "Error");
        end;

        return result;
    end;

    p13.Toast("Something went wrong. Please try again.", "Error");

    return result;
end;

u1.MOMENTS = {
    Wide = 864,
    Narrow = 560,
    Short = 300,
    CardW = 280,
    RowW = 288,
    Gap = 12,
    TallH = 290,
    RowH = 140
};

function u1.MomentsLayout(p17, p18, p19) -- Line: 144
    -- upvalues: u1 (copy)
    local MOMENTS = u1.MOMENTS;
    local v20 = tonumber(p19) or 0;
    local v21 = tonumber(p17) or 0;
    local v22 = tonumber(p18) or 0;

    if v20 < 3 then
        return nil;
    end;

    if MOMENTS.Wide <= v21 and MOMENTS.Short <= v22 then
        local math_floor_ret = math.floor((v21 + MOMENTS.Gap) / (MOMENTS.CardW + MOMENTS.Gap));

        return "Tall", math.clamp(math_floor_ret, 1, v20), MOMENTS.TallH;
    end;

    if v21 < MOMENTS.Narrow or (v21 - MOMENTS.Gap) / 2 < MOMENTS.RowW then
        return "Row", 1, MOMENTS.RowH;
    end;

    return "Row", 2, MOMENTS.RowH;
end;

function u1.Start(u23, u24) -- Line: 159
    -- upvalues: RunService (copy), UserInputService (copy), u2 (ref), u1 (copy), u3 (copy), MarketplaceService (copy), ShopArt (copy), Color3_new_ret (copy), u10 (copy), Encore (copy), Duet (copy), Products (copy), TextService (copy), u11 (copy), u12 (copy), ShopSongs (copy), ShopKits (copy), ShopFeature (copy), ShopBundle (copy), ImprovPreview (copy), statusLine (copy), GuiService (copy)
    local Kit = u23.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u24.State;
    local u25 = RunService:IsStudio();
    local TouchEnabled = UserInputService.TouchEnabled;
    local u26 = {
        Cards = {},
        Grids = {},
        Sheens = {},
        Prices = {}
    };
    local u27 = nil;
    u27 = u23.Window({
        Name = "Shop",
        Title = "The Jazz Club Shop",
        NarrowMaxH = 760,
        MaxSize = Vector2.new(1180, 680),
        Tabs = u2,

        OnTab = function(p28) -- Line: 173, Name: OnTab
            -- upvalues: u26 (copy), u1 (ref)
            u26.Jump(u26.Pages[p28]);

            if u1.Refresh then
                u1.Refresh();
            end;
        end,

        Selection = function() -- Line: 179, Name: Selection
            -- upvalues: u26 (copy)
            local v29 = u26.PadTarget and u26.PadTarget();

            return v29;
        end,

        OnClose = function() -- Line: 182, Name: OnClose
            -- upvalues: u26 (copy)
            u26.Show(false);
        end,

        OnOpen = function(p30) -- Line: 186, Name: OnOpen
            -- upvalues: u3 (ref), u26 (copy), u27 (ref), u1 (ref)
            local v31;

            if p30 then
                v31 = p30.Tab;
            else
                v31 = p30;
            end;

            local v32 = u3[v31] or v31;

            if v32 and u26.Pages[v32] then
                u27.MarkTab(v32);
                u26.Jump(u26.Pages[v32], true);
            elseif not u26.shown or p30 and p30.Top then
                u26.TopOfPage();
            end;

            if p30 and (p30.Focus == "Cash" or p30.Tab == "Currency") and u26.cashTitle then
                u26.Jump(u26.cashTitle, true);
            end;

            u1.Refresh();
            u26.Show(true);
            local v33 = p30 and p30.Song and u26.songs.Want(p30.Song);

            if v33 then
                u26.Jump(v33, true);
            end;

            if p30 and (p30.Kit and u26.kits) then
                task.defer(u26.feature.OpenKit, p30.Kit, p30.Color);
            end;
        end
    });
    local Body = u27.Body;
    local u34 = Kit.scroll({
        Name = "Page",
        Kind = "List",
        Parent = Body
    });
    u34.ZIndex = 7;
    Kit.pad(6, 14, 12, 8).Parent = u34;
    local v35 = Kit.list(Enum.FillDirection.Vertical, 22);
    v35.Parent = u34;
    Kit.ownCanvasY(u34, v35);
    u26.Pages = {};

    for i, v in u2 do
        local v36 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 7,
            Name = v.Id,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = i * 2,
            Parent = u34
        });
        Kit.list(Enum.FillDirection.Vertical, 12).Parent = v36;
        u26.Pages[v.Id] = v36;
    end;

    local u37 = new("Frame", {
        Name = "Purse",
        BorderSizePixel = 0,
        ZIndex = 7,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -72, 0, 5),
        Size = UDim2.fromOffset(0, 42),
        AutomaticSize = Enum.AutomaticSize.X,
        Paint = {
            BackgroundColor3 = "PanelHi"
        },
        Parent = u27.Header
    }, {
        Kit.corner(Theme.Radius.Pill),
        Kit.stroke("Stroke", 1.5, 0.2),
        Kit.pad(0, 7, 0, 12),
        Kit.list(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
    });
    local u38 = Kit.icon("coin", u37, 24, 8, "AccentBright");
    u38.LayoutOrder = 1;
    Kit.cashPlus({
        Order = 3,
        Z = 8,
        Parent = u37,

        OnClick = function() -- Line: 241, Name: OnClick
            -- upvalues: u27 (ref), u26 (copy)
            u27.MarkTab("Passes");
            u26.Jump(u26.cashTitle);
        end
    });
    u26.purseText = Kit.text({
        Name = "Cash",
        Text = "0",
        Font = "BodyBold",
        Size = 19,
        Color = "AccentBright",
        Order = 2,
        Z = 8,
        Wrap = false,
        Dim = UDim2.fromOffset(0, 42),
        Auto = Enum.AutomaticSize.X,
        Parent = u37
    });

    local function pursePlace() -- Line: 246
        -- upvalues: u27 (ref), u37 (copy), Kit (copy)
        local SetHeadRight = u27.SetHeadRight;
        local v39 = u37.AbsoluteSize.X / math.max(0.01, Kit.Scale or 1);
        SetHeadRight(math.ceil(v39) + 8);
    end;

    function u26.ShowCash() -- Line: 249
        -- upvalues: Kit (copy), State (copy), u26 (copy)
        local v40 = Kit.Format.Number((State.Profile or {}).JazzCash or 0);

        if u26.purseWide then
            v40 = v40 .. " Jazz Cash";
        end;

        u26.purseText.Text = v40;
    end;

    u37:GetPropertyChangedSignal("AbsoluteSize"):Connect(pursePlace);

    function u27.OnLayout(p41) -- Line: 254
        -- upvalues: u26 (copy), u38 (copy)
        u26.purseWide = p41 >= 760;
        u38.Visible = p41 >= 360;
        u26.ShowCash();
    end;

    u27.Relayout();
    local SetHeadRight = u27.SetHeadRight;
    local v42 = u37.AbsoluteSize.X / math.max(0.01, Kit.Scale or 1);
    SetHeadRight(math.ceil(v42) + 8);
    local u43 = new("UISizeConstraint", {
        Parent = u26.Pages[u2[#u2].Id]
    });
    u34:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 264, Name: fitLast
        -- upvalues: u43 (copy), u34 (copy), Kit (copy)
        local Vector2_new = Vector2.new;
        local v44 = u34.AbsoluteSize.Y / math.max(0.01, Kit.Scale);
        local v45 = math.floor(v44) - 16;
        u43.MinSize = Vector2_new(0, (math.max(0, v45)));
    end);
    local Vector2_new = Vector2.new;
    local v46 = u34.AbsoluteSize.Y / math.max(0.01, Kit.Scale);
    local v47 = math.floor(v46) - 16;
    u43.MinSize = Vector2_new(0, (math.max(0, v47)));

    local function topOf(p48) -- Line: 272
        -- upvalues: u34 (copy)
        return p48.AbsolutePosition.Y - u34.AbsolutePosition.Y + u34.CanvasPosition.Y;
    end;

    local function near(p49, p50) -- Line: 276
        -- upvalues: u34 (copy)
        local v51 = p49.AbsolutePosition.Y - u34.AbsolutePosition.Y;
        local v52;

        if v51 + p49.AbsoluteSize.Y > -p50 then
            v52 = v51 < u34.AbsoluteSize.Y + p50;
        else
            v52 = false;
        end;

        return v52;
    end;

    function u26.Watch() -- Line: 282
        -- upvalues: u26 (copy), u34 (copy)
        if u26.watching or not u26.shown then
            return;
        end;

        u26.watching = true;
        task.defer(function() -- Line: 287
            -- upvalues: u26 (ref), u34 (ref)
            u26.watching = false;

            if not u26.shown then
                return;
            end;

            local Frame = u26.feature.Frame;
            local v53 = Frame.AbsolutePosition.Y - u34.AbsolutePosition.Y;
            local v54;

            if v53 + Frame.AbsoluteSize.Y > -30 then
                v54 = v53 < u34.AbsoluteSize.Y + 30;
            else
                v54 = false;
            end;

            u26.feature.SetNear(v54);
            local Visible = u26.bundle.Frame.Visible;

            if Visible then
                local Frame2 = u26.bundle.Frame;
                local v55 = Frame2.AbsolutePosition.Y - u34.AbsolutePosition.Y;

                if v55 + Frame2.AbsoluteSize.Y > -10 then
                    Visible = v55 < u34.AbsoluteSize.Y + 10;
                else
                    Visible = false;
                end;
            end;

            u26.bundle.SetNear(Visible);
            local ImprovPass = u26.Cards.ImprovPass;

            if ImprovPass then
                local Slot = ImprovPass.Slot;
                local v56 = Slot.AbsolutePosition.Y - u34.AbsolutePosition.Y;
                local v57;

                if v56 + Slot.AbsoluteSize.Y > -40 then
                    v57 = v56 < u34.AbsoluteSize.Y + 40;
                else
                    v57 = false;
                end;

                if v57 and not u26.covered then
                    u26.Instrument(true);
                else
                    local Slot2 = ImprovPass.Slot;
                    local v58 = Slot2.AbsolutePosition.Y - u34.AbsolutePosition.Y;
                    local v59;

                    if v58 + Slot2.AbsoluteSize.Y > -400 then
                        v59 = v58 < u34.AbsoluteSize.Y + 400;
                    else
                        v59 = false;
                    end;

                    if not v59 then
                        u26.Instrument(false);
                    end;
                end;
            end;

            u26.songs.Watch();
            u26.songs.ShowBar();
            u26.BestMotion();
        end);
    end;

    function u26.BestMotion() -- Line: 310
        -- upvalues: u26 (copy), u34 (copy), Kit (copy)
        for _, v in { "Best", "New" } do
            local v60 = u26[v];

            if v60 then
                local Set = v60.Set;
                local v61;

                if u26.shown == true then
                    v61 = v60.Frame.Visible;

                    if v61 then
                        local Frame = v60.Frame;
                        local v62 = Frame.AbsolutePosition.Y - u34.AbsolutePosition.Y;

                        if v62 + Frame.AbsoluteSize.Y > -40 then
                            v61 = v62 < u34.AbsoluteSize.Y + 40;
                        else
                            v61 = false;
                        end;

                        if v61 then
                            v61 = not Kit.Reduced();
                        end;
                    end;
                else
                    v61 = false;
                end;

                Set(v61);
            end;
        end;
    end;

    local function maxY() -- Line: 318
        -- upvalues: u34 (copy)
        return math.max(0, u34.AbsoluteCanvasSize.Y - u34.AbsoluteSize.Y);
    end;

    local function goal(p63) -- Line: 321
        -- upvalues: u34 (copy)
        local Vector2_new2 = Vector2.new;
        local v64 = p63.AbsolutePosition.Y - u34.AbsolutePosition.Y + u34.CanvasPosition.Y - 4;
        local math_max_ret = math.max(0, u34.AbsoluteCanvasSize.Y - u34.AbsoluteSize.Y);

        return Vector2_new2(0, (math.clamp(v64, 0, math_max_ret)));
    end;

    local function sectionInView() -- Line: 325
        -- upvalues: u34 (copy), u2 (ref), u26 (copy)
        local Y = u34.CanvasPosition.Y;
        local Y2 = u34.AbsoluteSize.Y;
        local Id = u2[1].Id;

        for _, v in u2 do
            if u26.Pages[v.Id].AbsolutePosition.Y - u34.AbsolutePosition.Y + u34.CanvasPosition.Y <= Y + Y2 / 3 then
                Id = v.Id;
            end;
        end;

        if math.max(0, u34.AbsoluteCanvasSize.Y - u34.AbsoluteSize.Y) > 2 and math.max(0, u34.AbsoluteCanvasSize.Y - u34.AbsoluteSize.Y) - 2 <= Y then
            Id = u2[#u2].Id;
        end;

        return Id;
    end;

    local function track() -- Line: 338
        -- upvalues: u26 (copy), u27 (ref), sectionInView (copy)
        u26.Watch();

        if u26.jump or not u27.IsOpen() then
            return;
        end;

        local v65 = sectionInView();

        if v65 ~= u27.Tab then
            u27.MarkTab(v65);
        end;
    end;

    local function stopJump() -- Line: 348
        -- upvalues: u26 (copy)
        u26.jump = nil;

        if u26.jumpTween then
            u26.jumpTween:Cancel();
            u26.jumpTween = nil;
        end;
    end;

    function u26.Jump(u66, p67) -- Line: 358
        -- upvalues: u26 (copy), u24 (copy), Kit (copy), u34 (copy), Theme (copy), u27 (ref), sectionInView (copy), u23 (copy)
        u26.jump = nil;

        if u26.jumpTween then
            u26.jumpTween:Cancel();
            u26.jumpTween = nil;
        end;

        local u68;

        if u24.Input == nil or u24.Input.DeviceKind == nil then
            u68 = false;
        else
            u68 = u24.Input:DeviceKind() == "Gamepad";
        end;

        local v69 = p67 or (u68 or Kit.Reduced());
        local u70 = {
            To = u66
        };
        u26.jump = u70;

        if v69 then
            local Vector2_new2 = Vector2.new;
            local v71 = u66.AbsolutePosition.Y - u34.AbsolutePosition.Y + u34.CanvasPosition.Y - 4;
            local math_max_ret = math.max(0, u34.AbsoluteCanvasSize.Y - u34.AbsoluteSize.Y);
            u34.CanvasPosition = Vector2_new2(0, (math.clamp(v71, 0, math_max_ret)));
            task.spawn(function() -- Line: 378
                -- upvalues: u26 (ref), u70 (copy), u66 (copy), u34 (ref), Theme (ref), u27 (ref), sectionInView (ref), u68 (copy), u23 (ref)
                local os_clock_ret = os.clock();
                local v72 = -1;
                local v73 = -1;
                local v74 = 0;

                for i = 1, 300 do
                    task.wait();

                    if u26.jump ~= u70 then
                        return;
                    end;

                    local v75 = u66.AbsolutePosition.Y - u34.AbsolutePosition.Y + u34.CanvasPosition.Y;
                    local math_max_ret2 = math.max(0, u34.AbsoluteCanvasSize.Y - u34.AbsoluteSize.Y);
                    v74 = (math.abs(v75 - v72) >= 0.5 or math.abs(math_max_ret2 - v73) >= 0.5) and 0 or v74 + 1;
                    local Vector2_new3 = Vector2.new;
                    local v76 = u66.AbsolutePosition.Y - u34.AbsolutePosition.Y + u34.CanvasPosition.Y - 4;
                    local math_max_ret3 = math.max(0, u34.AbsoluteCanvasSize.Y - u34.AbsoluteSize.Y);
                    u34.CanvasPosition = Vector2_new3(0, (math.clamp(v76, 0, math_max_ret3)));
                    u26.Watch();

                    if v74 >= 2 and os.clock() - os_clock_ret >= Theme.Motion.Open + 0.2 then
                        break;
                    end;

                    v73 = math_max_ret2;
                    v72 = v75;
                    local _ = i;
                end;

                u26.jump = nil;

                if u26.jumpTween then
                    u26.jumpTween:Cancel();
                    u26.jumpTween = nil;
                end;

                u26.Watch();

                if not u26.jump and u27.IsOpen() then
                    local v77 = sectionInView();

                    if v77 ~= u27.Tab then
                        u27.MarkTab(v77);
                    end;
                end;

                if u68 then
                    u23.FocusWindow(u27, true);
                end;
            end);

            return;
        end;

        local tween = Kit.tween;
        local Long = Theme.Motion.Long;
        local v78 = {};
        local Vector2_new2 = Vector2.new;
        local v79 = u66.AbsolutePosition.Y - u34.AbsolutePosition.Y + u34.CanvasPosition.Y - 4;
        local math_max_ret = math.max(0, u34.AbsoluteCanvasSize.Y - u34.AbsoluteSize.Y);
        v78.CanvasPosition = Vector2_new2(0, (math.clamp(v79, 0, math_max_ret)));
        u26.jumpTween = tween(u34, Long, v78, Theme.Motion.EaseOut);
        task.delay(Theme.Motion.Long + 0.1, function() -- Line: 366
            -- upvalues: u26 (ref), u70 (copy)
            if u26.jump == u70 then
                u26.jump = nil;

                if u26.jumpTween then
                    u26.jumpTween:Cancel();
                    u26.jumpTween = nil;
                end;
            end;
        end);
    end;

    function u26.TopOfPage() -- Line: 401
        -- upvalues: u26 (copy), u34 (copy), u27 (ref), u2 (ref), track (copy)
        u26.jump = nil;

        if u26.jumpTween then
            u26.jumpTween:Cancel();
            u26.jumpTween = nil;
        end;

        u34.CanvasPosition = Vector2.zero;
        u27.MarkTab(u2[1].Id);
        task.delay(0.05, track);
    end;

    u34:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(track);
    u34:GetPropertyChangedSignal("AbsoluteSize"):Connect(track);
    u34:GetPropertyChangedSignal("CanvasPosition"):Connect(track);
    u34.InputChanged:Connect(function(p80) -- Line: 410
        -- upvalues: u26 (copy)
        if p80.UserInputType == Enum.UserInputType.MouseWheel then
            u26.jump = nil;

            if u26.jumpTween then
                u26.jumpTween:Cancel();
                u26.jumpTween = nil;
            end;
        end;
    end);
    u34.InputBegan:Connect(function(p81) -- Line: 415
        -- upvalues: u26 (copy)
        if p81.UserInputType == Enum.UserInputType.Touch or p81.UserInputType == Enum.UserInputType.MouseButton1 then
            u26.jump = nil;

            if u26.jumpTween then
                u26.jumpTween:Cancel();
                u26.jumpTween = nil;
            end;
        end;
    end);

    local function pending(p82, p83) -- Line: 433
        -- upvalues: u1 (ref), u23 (copy)
        return u1.Pending(u23, p82, p83, u1.Refresh);
    end;

    local function fetchPrice(u84) -- Line: 446
        -- upvalues: u24 (copy), MarketplaceService (ref), u26 (copy), u1 (ref)
        if u84.Id == 0 or u24.Mock then
            return;
        end;

        task.spawn(function() -- Line: 450
            -- upvalues: u84 (copy), MarketplaceService (ref), u26 (ref), u1 (ref)
            local u85;

            if u84.Kind == "GamePass" then
                u85 = Enum.InfoType.GamePass;
            else
                u85 = Enum.InfoType.Product;
            end;

            local success, result = pcall(function() -- Line: 452
                -- upvalues: MarketplaceService (ref), u84 (ref), u85 (copy)
                return MarketplaceService:GetProductInfoAsync(u84.Id, u85);
            end);

            if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                u26.Prices[u84.Key] = result.PriceInRobux;

                if u1.Refresh then
                    u1.Refresh();
                end;
            end;
        end);
    end;

    local function grid(p86, p87) -- Line: 465
        -- upvalues: new (copy), u26 (copy)
        local v88 = {
            Frame = new("Frame", {
                Name = "Grid",
                BackgroundTransparency = 1,
                ZIndex = 7,
                Size = UDim2.new(1, 0, 0, 0),
                LayoutOrder = p87,
                Parent = p86
            }),
            Cards = {}
        };
        table.insert(u26.Grids, v88);

        return v88;
    end;

    local u89 = u25 and 38 or 0;

    local function productCard(p90, u91, p92, p93) -- Line: 477
        -- upvalues: ShopArt (ref), new (copy), Color3_new_ret (ref), Kit (copy), Theme (copy), u10 (ref), u25 (copy), u23 (copy), u24 (copy), u1 (ref), Encore (ref), Duet (ref), u26 (copy), Products (ref), MarketplaceService (ref), TouchEnabled (copy)
        local v94 = ShopArt.Palette[p93];
        local v95 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 8,
            Name = u91.Key,
            LayoutOrder = p92,
            Parent = p90.Frame
        });
        local u96 = new("Frame", {
            Name = "Face",
            BorderSizePixel = 0,
            ZIndex = 8,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3_new_ret,
            Parent = v95
        }, { Kit.corner(Theme.Radius.Medium), Kit.gradient(v94.Card[1], v94.Card[2], 90), new("UIScale", {
                Name = "Lift",
                Scale = 1
            }) });
        local u97 = new("UIStroke", {
            Thickness = 2,
            Transparency = 0.3,
            Color = v94.Edge,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = u96
        });
        local v98, u99 = ShopArt.scene(u96, p93, 9);
        local v100 = new("Frame", {
            Name = "Model",
            BackgroundTransparency = 1,
            ZIndex = 10,
            Parent = u96
        });
        local v101 = Kit.text({
            Name = "Title",
            Font = "Display",
            Size = 20,
            Z = 10,
            Wrap = false,
            Text = u91.Name,
            Dim = UDim2.new(1, -28, 0, 26),
            Parent = u96
        });
        Kit.scaleDown(v101, 14);
        local v102 = Kit.text({
            Name = "Desc",
            Size = 15,
            Color = "Text",
            Z = 10,
            Wrap = false,
            Text = u10[u91.Key] or "",
            Dim = UDim2.new(1, -28, 0, 20),
            Y = Enum.TextYAlignment.Top,
            Parent = u96
        });
        v102.TextTransparency = 0.12;
        Kit.scaleDown(v102, 12);
        local v103 = Kit.text({
            Name = "Status",
            Text = "",
            Font = "BodyBold",
            Size = 15,
            Color = "AccentBright",
            Z = 10,
            Wrap = false,
            Dim = UDim2.new(1, -28, 0, 20),
            Y = Enum.TextYAlignment.Top,
            Parent = u96
        });
        Kit.scaleDown(v103, 12);
        local u104 = Kit.button({
            Name = "Buy",
            Text = "Buy",
            Style = "Gold",
            TextSize = 19,
            Z = 11,
            Sound = false,
            Anchor = Vector2.new(0, 1),
            Size = UDim2.new(1, -24, 0, 54),
            Parent = u96
        });
        local v105 = new("Frame", {
            Name = "OwnedPlate",
            BorderSizePixel = 0,
            BackgroundTransparency = 0.5,
            Visible = false,
            ZIndex = 11,
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = Color3.new(0, 0, 0),
            Parent = u96
        }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("Accent", 1.5, 0.35) });
        Kit.text({
            Name = "Label",
            Text = "✓ Owned",
            Font = "BodyBold",
            Size = 19,
            Color = "AccentBright",
            Z = 12,
            Wrap = false,
            Dim = UDim2.fromScale(1, 1),
            X = Enum.TextXAlignment.Center,
            Parent = v105
        });
        local u106 = Kit.button({
            Name = "TestGrant",
            Text = "Test grant (Studio only)",
            Style = "Ghost",
            TextSize = 13,
            Z = 11,
            NoMinTouch = true,
            Anchor = Vector2.new(0, 1),
            Size = UDim2.new(1, -24, 0, 32),
            Parent = u96
        });
        u106.Visible = u25;
        u104.Activated:Connect(function() -- Line: 506
            -- upvalues: u104 (copy), Kit (ref), u91 (copy), u23 (ref), u24 (ref), u1 (ref)
            if u104:GetAttribute("Disabled") then
                return;
            end;

            Kit.sound("Click");

            if u91.Key == "FeaturedEncore" then
                u23.Open("Encore", {
                    Kind = "Self"
                });

                return;
            end;

            if u91.Key == "FeaturedDuet" then
                u23.Open("Duet");

                return;
            end;

            u1.Pending(u23, u104, function() -- Line: 518
                -- upvalues: u24 (ref), u91 (ref)
                return u24.Actions.Call("Buy", {
                    key = u91.Key
                });
            end, u1.Refresh);
        end);
        u106.Activated:Connect(function() -- Line: 522
            -- upvalues: u106 (copy), u24 (ref), u91 (copy), u23 (ref), u1 (ref)
            u1.Pending(u23, u106, function() -- Line: 523
                -- upvalues: u24 (ref), u91 (ref), u23 (ref)
                local v107 = u24.Actions.Call("TestGrant", {
                    key = u91.Key
                });

                if v107.ok then
                    u23.Toast(u91.Key == "FeaturedEncore" and "Studio test grant: a Featured Encore of your own. To test a gift, give it with Use as Gift." or (u91.Key == "FeaturedDuet" and "Studio test grant: a Duet. Press Use saved Duet to invite someone." or "Studio test grant: " .. u91.Name), "Reward");
                end;

                return v107;
            end, u1.Refresh);
        end);
        local u108 = {
            Slot = v95,
            Face = u96,
            Art = v98,
            Pic = u99,
            Model = v100,
            Edge = u97,
            Title = v101,
            Buy = u104,
            Test = u106,
            Plate = v105,
            Status = v103,
            Desc = v102,
            Product = u91,
            Palette = v94
        };

        if u91.Key == "FeaturedEncore" then
            Encore.Card(u23, u108);
        elseif u91.Key == "FeaturedDuet" then
            Duet.Card(u23, u108);
        end;

        if u91.Key == "ImprovPass" then
            u108.Side = Kit.button({
                Name = "Preview",
                Text = "Preview",
                Style = "Ghost",
                TextSize = 19,
                Z = 11,
                Sound = false,
                Anchor = Vector2.new(0, 1),
                Size = UDim2.fromOffset(120, 54),
                Parent = u96,

                OnClick = function() -- Line: 544, Name: OnClick
                    -- upvalues: u26 (ref)
                    u26.OpenPreview();
                end
            });

            for _, v in { u104, u108.Side } do
                local Label = v.Label;
                local Label2 = v.Label;
                local UDim2_new_ret = UDim2.new(1, -8, 1, 0);
                local UDim2_fromOffset_ret = UDim2.fromOffset(4, 0);
                Label.Size = UDim2_new_ret;
                Label2.Position = UDim2_fromOffset_ret;
                Kit.scaleDown(v.Label, 13);
            end;
        end;

        if u91.Kind == "GamePass" and Products.Giftable(u91.Key, Products.TestHere(u25)) then
            local u109 = Products.GiftProduct(u91.Key);
            u108.Gift = Kit.button({
                Name = "Gift",
                Text = "Gift this pass",
                Style = "Secondary",
                TextSize = 17,
                Z = 11,
                Anchor = Vector2.new(0, 1),
                Size = UDim2.fromOffset(120, 44),
                Parent = u96,

                OnClick = function() -- Line: 556, Name: OnClick
                    -- upvalues: u23 (ref), u91 (copy), u109 (copy), Kit (ref), u26 (ref)
                    local Open = u23.Open;
                    local v110 = {
                        Key = u91.Key
                    };
                    local v111 = u109;
                    local v112;

                    if v111.Kind == "JazzCash" then
                        v112 = "♪ " .. Kit.Format.Number(v111.Cash);
                    else
                        v112 = "R$ " .. Kit.Format.Number(u26.Prices[v111.Key] or v111.Price);
                    end;

                    v110.Price = v112;
                    Open("Gift", v110);
                end
            });
            p90.Gifts = true;

            if u109.Id ~= 0 and not u24.Mock then
                task.spawn(function() -- Line: 450
                    -- upvalues: u109 (copy), MarketplaceService (ref), u26 (ref), u1 (ref)
                    local u113;

                    if u109.Kind == "GamePass" then
                        u113 = Enum.InfoType.GamePass;
                    else
                        u113 = Enum.InfoType.Product;
                    end;

                    local success, result = pcall(function() -- Line: 452
                        -- upvalues: MarketplaceService (ref), u109 (ref), u113 (copy)
                        return MarketplaceService:GetProductInfoAsync(u109.Id, u113);
                    end);

                    if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                        u26.Prices[u109.Key] = result.PriceInRobux;

                        if u1.Refresh then
                            u1.Refresh();
                        end;
                    end;
                end);
            end;
        end;

        if u91.Soon and not u108.DuetCard or (u108.EncoreSoon or u108.DuetSoon) then
            u108.Soon = ShopArt.ribbon(u96, "Coming soon", 14);
        end;

        if u91.Grant or u91.PassCash then
            local u114;

            if type(u91.PassCredits) == "table" then
                u114 = tonumber(u91.PassCredits.FeaturedEncore) or nil;
            else
                u114 = nil;
            end;

            local u115;

            if u114 then
                u115 = new("Frame", {
                    Name = "Amount",
                    BackgroundTransparency = 1,
                    ZIndex = 12,
                    AnchorPoint = Vector2.new(0, 1),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Size = UDim2.new(),
                    Parent = u96
                });
                local v116 = Kit.list(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Bottom);
                v116.Name = "Flow";
                v116.Parent = u115;
                u108.Flow = v116;
            else
                u115 = u96;
            end;

            local function pill(p117, p118) -- Line: 582
                -- upvalues: new (ref), u114 (copy), u115 (ref), Kit (ref), Theme (ref)
                local v119 = {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.25,
                    ZIndex = 12,
                    Name = p117
                };
                local v120;

                if u114 then
                    v120 = Vector2.zero;
                else
                    v120 = Vector2.new(0, 1);
                end;

                v119.AnchorPoint = v120;
                v119.AutomaticSize = Enum.AutomaticSize.X;
                v119.Size = UDim2.fromOffset(0, 38);
                v119.BackgroundColor3 = Color3.fromRGB(6, 20, 15);
                v119.LayoutOrder = p118;
                v119.Parent = u115;

                return new("Frame", v119, {
                    Kit.corner(Theme.Radius.Pill),
                    Kit.stroke("AccentBright", 1.5, 0.35),
                    Kit.pad(0, 14, 0, 8),
                    Kit.list(Enum.FillDirection.Horizontal, 7, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
                });
            end;

            local v121 = pill(u114 and "Cash" or "Amount", 1);
            Kit.icon("coin", v121, 24, 13, "AccentBright").LayoutOrder = 1;
            local v122;

            if u114 then
                v122 = u115;
            else
                v122 = v121;
            end;

            u108.Amount = v122;
            u108.CashPill = v121;
            local v123;

            if u91.Grant then
                v123 = Kit.Format.Number(u91.Grant.JazzCash);
            else
                v123 = "+" .. Kit.Format.Number(u91.PassCash);
            end;

            u108.AmountText = Kit.text({
                Name = "Number",
                Font = "Display",
                Size = 27,
                Color = "AccentBright",
                Order = 2,
                Z = 13,
                Wrap = false,
                Text = v123,
                Dim = UDim2.new(0, 0, 1, 0),
                Auto = Enum.AutomaticSize.X,
                Parent = v121
            });

            if u114 then
                local v124 = pill("Encores", 2);
                Kit.icon("mic", v124, 24, 13, "AccentBright").LayoutOrder = 1;
                u108.EncPill = v124;
                u108.EncCount = u114;
                u108.EncText = Kit.text({
                    Name = "Number",
                    Font = "Display",
                    Size = 27,
                    Color = "AccentBright",
                    Order = 2,
                    Z = 13,
                    Wrap = false,
                    Text = "+" .. u114 .. " Encores",
                    Dim = UDim2.new(0, 0, 1, 0),
                    Auto = Enum.AutomaticSize.X,
                    Parent = v124
                });
            end;

            if u91.Grant then
                u108.Flag = ShopArt.ribbon(u96, "Best deal!", 14);
                u108.Flag.Visible = false;
            end;
        end;

        local function lift(p125) -- Line: 608
            -- upvalues: u26 (ref), Kit (ref), u96 (copy), Theme (ref), u97 (copy), u108 (copy), u99 (copy), TouchEnabled (ref)
            if p125 and u26.covered then
                return;
            end;

            Kit.tween(u96.Lift, Theme.Motion.Quick, {
                Scale = p125 and 1.015 or 1
            });
            Kit.tween(u97, Theme.Motion.Quick, {
                Transparency = (p125 or u108.Owned) and 0 or 0.3
            });
            Kit.tween(u99.Pop, Theme.Motion.Short, {
                Scale = p125 and 1.07 or 1
            }, Theme.Motion.EaseBack);

            if u26.sax and u108.Model == u26.sax.Holder.Parent then
                if p125 then
                    p125 = not TouchEnabled;
                end;

                u26.sax:SetSpin(p125);
            end;
        end;

        u96.MouseEnter:Connect(function() -- Line: 619
            -- upvalues: lift (copy)
            lift(true);
        end);
        u96.MouseLeave:Connect(function() -- Line: 622
            -- upvalues: lift (copy)
            lift(false);
        end);

        for _, v in { u104, u108.Buy2 } do
            v.SelectionGained:Connect(function() -- Line: 626
                -- upvalues: lift (copy)
                lift(true);
            end);
            v.SelectionLost:Connect(function() -- Line: 629
                -- upvalues: lift (copy)
                lift(false);
            end);
            table.insert(u26.Sheens, ShopArt.sheen(v));
        end;

        if u108.Side then
            u108.Side.SelectionGained:Connect(function() -- Line: 635
                -- upvalues: lift (copy)
                lift(true);
            end);
            u108.Side.SelectionLost:Connect(function() -- Line: 638
                -- upvalues: lift (copy)
                lift(false);
            end);
        end;

        table.insert(p90.Cards, u108);
        u26.Cards[u91.Key] = u108;

        if u91.Id ~= 0 then
            if u24.Mock then
                return u108;
            end;

            task.spawn(function() -- Line: 450
                -- upvalues: u91 (copy), MarketplaceService (ref), u26 (ref), u1 (ref)
                local u126;

                if u91.Kind == "GamePass" then
                    u126 = Enum.InfoType.GamePass;
                else
                    u126 = Enum.InfoType.Product;
                end;

                local success, result = pcall(function() -- Line: 452
                    -- upvalues: MarketplaceService (ref), u91 (ref), u126 (copy)
                    return MarketplaceService:GetProductInfoAsync(u91.Id, u126);
                end);

                if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                    u26.Prices[u91.Key] = result.PriceInRobux;

                    if u1.Refresh then
                        u1.Refresh();
                    end;
                end;
            end);
        end;

        return u108;
    end;

    local function sideArt(p127, p128) -- Line: 652
        if p127 == "Wide" then
            return math.floor(p128 * 0.44);
        end;

        local math_clamp_ret = math.clamp(p128 * 0.32, 92, 150);

        return math.floor(math_clamp_ret);
    end;

    function u26.PlacePills(p129, p130, p131, p132, p133, p134) -- Line: 661
        -- upvalues: Kit (copy), TextService (ref)
        local v135 = p133 - 12;
        local v136 = "+" .. p129.EncCount .. " Encores";
        local v137 = "+" .. p129.EncCount;

        local function width(p138, u139, p140) -- Line: 665
            -- upvalues: Kit (ref), TextService (ref)
            Kit.minText(p138, p140);
            local TextSize = p138.TextSize;
            local success, result = pcall(function() -- Line: 668
                -- upvalues: TextService (ref), u139 (copy), TextSize (copy)
                return TextService:GetTextSize(u139, TextSize, Enum.Font.JosefinSans, Vector2.new(100000, 100000)).X;
            end);
            local v141;

            if success and (type(result) == "number" and result > 0) then
                v141 = result * 1.1;
            else
                v141 = #u139 * TextSize * 0.62;
            end;

            return math.ceil(v141) + 53;
        end;

        local v142 = false;
        local v143 = nil;

        for _, v in {
            { 38, 27, v136 },
            { 30, 19, v136 },
            { 38, 27, v137 },
            { 30, 19, v137 }
        } do
            if width(p129.AmountText, p129.AmountText.Text, v[2]) + 6 + width(p129.EncText, v[3], v[2]) <= v135 then
                v143 = v;
                break;
            end;
        end;

        if not v143 then
            v142 = p130 == "Row";

            if v142 and width(p129.EncText, v136, 19) <= v135 then
                v143 = { 30, 19, v136 };
            else
                v143 = { 30, 19, v137 };
            end;
        end;

        local v144 = v143[1];
        local v145 = v143[2];
        local CashPill = p129.CashPill;
        local EncPill = p129.EncPill;
        local UDim2_fromOffset_ret = UDim2.fromOffset(0, v144);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(0, v144);
        CashPill.Size = UDim2_fromOffset_ret;
        EncPill.Size = UDim2_fromOffset_ret2;
        local v146 = width(p129.AmountText, p129.AmountText.Text, v145);
        local v147 = width(p129.EncText, v143[3], v145);
        p129.EncText.Text = v143[3];
        local v148;

        if v142 then
            v148 = Enum.FillDirection.Vertical;
        else
            v148 = Enum.FillDirection.Horizontal;
        end;

        p129.Flow.FillDirection = v148;
        local EncPill2 = p129.EncPill;
        p129.CashPill.LayoutOrder = v142 and 2 or 1;
        EncPill2.LayoutOrder = v142 and 1 or 2;
        p129.Amount.Position = UDim2.fromOffset(p131 + 6, p132 + p134 - 6);
        local v149 = math.min(p133, p134) * 0.95;
        local v150;

        if v142 then
            v150 = math.max(v146, v147);
        else
            v150 = v146 + 6 + v147;
        end;

        local v151 = 0.68;

        if 6 + v150 > p133 / 2 - v149 * v151 * 0.98 / 2 - 2 then
            if v142 then
                v144 = 2 * v144 + 6;
            end;

            local v152 = (p134 - 6 - v144 - 3 - (p134 - v149) / 2) / math.max(1, v149 * 0.97);
            v151 = math.clamp(v152, 0.3, 0.68);
        end;

        p129.Pic:SetAttribute("ClearShare", math.floor(v151 * 1000 + 0.5) / 1000);
        p129.Amount:SetAttribute("Stacked", v142);
    end;

    function u26.GiftRow(p153) -- Line: 708
        -- upvalues: Kit (copy)
        return not p153 and 0 or math.max(44, Kit.MinTouch) + 8;
    end;

    function u26.Place(p154, p155, p156, p157, p158, p159) -- Line: 712
        -- upvalues: Kit (copy), u26 (copy), u89 (copy), Encore (ref), Duet (ref)
        local table_concat_ret = table.concat({
            p155,
            p156,
            p157,
            p158 or 0,
            p159 or 0,
            Kit.MinTouch,
            Kit.MinText
        }, "|");

        if p154.Placed == table_concat_ret then
            return;
        end;

        p154.Placed = table_concat_ret;
        local math_max_ret = math.max(54, Kit.MinTouch);
        local v160 = 20;
        local v161 = p158 ~= nil and true or p154.Buy2 ~= nil;
        local v162 = math.max(0, (p158 or 2) - 2) * 18;
        local v163 = u26.GiftRow(p154.Gift ~= nil);
        local v164 = u89 + 10 + v163;
        local v165, v166, v167;

        if p155 == "Tall" then
            p159 = p156 - 12;
            v165 = p157 - 6 - ((p154.Product.Grant and 4 or (not v161 and 22 or v162 + 40)) + 35 + 8 + math_max_ret + v164);
            v166 = v165 + 6 + 9;
            v167 = 12;
        else
            if not p159 then
                if p155 == "Wide" then
                    p159 = math.floor(p156 * 0.44);
                else
                    local math_clamp_ret = math.clamp(p156 * 0.32, 92, 150);
                    p159 = math.floor(math_clamp_ret);
                end;
            end;

            v165 = p157 - 12;
            v167 = p159 + 6 + 14;

            if p155 == "Wide" then
                v166 = 22;
            else
                v166 = 10;
            end;
        end;

        if p155 == "Row" or v161 then
            v160 = v162 + 38;
        end;

        local Art = p154.Art;
        local Art2 = p154.Art;
        local UDim2_fromOffset_ret = UDim2.fromOffset(6, 6);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(p159, v165);
        Art.Position = UDim2_fromOffset_ret;
        Art2.Size = UDim2_fromOffset_ret2;
        local Model = p154.Model;
        local Size = p154.Art.Size;
        p154.Model.Position = p154.Art.Position;
        Model.Size = Size;
        local v168 = p155 == "Wide" and 38 or 26;
        Kit.minText(p154.Title, p155 == "Wide" and 30 or (p155 == "Row" and 19 or 21));
        local Title = p154.Title;
        local Title2 = p154.Title;
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(v167, v166);
        local UDim2_new_ret = UDim2.new(1, -(v167 + 12), 0, v168);
        Title.Position = UDim2_fromOffset_ret3;
        Title2.Size = UDim2_new_ret;

        for _, v in { p154.Desc, p154.Status } do
            Kit.minText(v, p155 == "Wide" and 17 or 15);
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(v167, v166 + v168);
            local UDim2_new_ret2 = UDim2.new(1, -(v167 + 12), 0, v160 + (p155 == "Wide" and 6 or 0));
            v.Position = UDim2_fromOffset_ret4;
            v.Size = UDim2_new_ret2;
        end;

        p154.Desc.TextWrapped = v162 > 0;
        local Buy = p154.Buy;
        local Buy2 = p154.Buy;
        local UDim2_new_ret2 = UDim2.new(0, v167, 1, -v164);
        local UDim2_new_ret3 = UDim2.new(1, -(v167 + 12), 0, math_max_ret);
        Buy.Position = UDim2_new_ret2;
        Buy2.Size = UDim2_new_ret3;

        if p154.Gift then
            local Gift = p154.Gift;
            local Gift2 = p154.Gift;
            local UDim2_new_ret4 = UDim2.new(0, v167, 1, -(u89 + 10));
            local UDim2_new_ret5 = UDim2.new(1, -(v167 + 12), 0, v163 - 8);
            Gift.Position = UDim2_new_ret4;
            Gift2.Size = UDim2_new_ret5;
        end;

        if p154.Side then
            local v169 = p156 - (v167 + 12);
            local math_floor_ret = math.floor((v169 - 8) / 2);
            local Side = p154.Side;
            local Side2 = p154.Side;
            local Position = p154.Buy.Position;
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(math_floor_ret, math_max_ret);
            Side.Position = Position;
            Side2.Size = UDim2_fromOffset_ret4;
            local Buy3 = p154.Buy;
            local Buy4 = p154.Buy;
            local UDim2_new_ret4 = UDim2.new(0, v167 + math_floor_ret + 8, 1, -v164);
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(v169 - math_floor_ret - 8, math_max_ret);
            Buy3.Position = UDim2_new_ret4;
            Buy4.Size = UDim2_fromOffset_ret5;
            Kit.minText(p154.Side.Label, p155 == "Wide" and 22 or (p155 == "Row" and 17 or 19));
        end;

        local Plate = p154.Plate;
        local Size2 = p154.Buy.Size;
        p154.Plate.Position = p154.Buy.Position;
        Plate.Size = Size2;
        local Test = p154.Test;
        local Test2 = p154.Test;
        local UDim2_new_ret4 = UDim2.new(0, v167, 1, -9);
        local UDim2_new_ret5 = UDim2.new(1, -(v167 + 12), 0, 32);
        Test.Position = UDim2_new_ret4;
        Test2.Size = UDim2_new_ret5;
        Kit.minText(p154.Buy.Label, p155 == "Wide" and 22 or (p155 == "Row" and 17 or 19));

        if p154.Soon then
            p154.Soon.Position = UDim2.fromOffset(12, 12);
        end;

        if p154.Buy2 then
            Encore.PlaceCard(Kit, p154, p155, 6, 6, v165);
        elseif p154.DuetCard then
            Duet.PlaceCard(Kit, p154, p155, 6, 6, v165);
        end;

        if p154.EncPill then
            u26.PlacePills(p154, p155, 6, 6, p159, v165);

            return;
        end;

        if p154.Amount then
            local v170 = p155 == "Row";
            p154.Amount.Size = UDim2.fromOffset(0, v170 and 30 or 38);
            p154.Amount.Position = UDim2.fromOffset(12, v165 + 6 - 6);
            Kit.minText(p154.AmountText, v170 and 19 or 27);

            if p154.Flag then
                p154.Flag.Position = UDim2.fromOffset(12, 12);
            end;
        end;
    end;

    local Passes = u26.Pages.Passes;
    ShopArt.header(Passes, "Game passes", 1, "Passes");
    local u171 = grid(Passes, 2);
    u171.Same = true;
    local v172 = {};

    local function credit(p173) -- Line: 428
        -- upvalues: State (copy)
        local Credits = (State.Profile or {}).Credits;

        return Credits and Credits[p173] or nil;
    end;

    local function profile() -- Line: 421
        -- upvalues: State (copy)
        return State.Profile or {};
    end;

    local function entitlement(p174) -- Line: 424
        -- upvalues: State (copy)
        local Entitlements = (State.Profile or {}).Entitlements;

        return Entitlements and Entitlements[p174] or 0;
    end;

    local function priceText(p175) -- Line: 437
        -- upvalues: Kit (copy), u26 (copy)
        if p175.Kind == "JazzCash" then
            return "♪ " .. Kit.Format.Number(p175.Cash);
        end;

        return "R$ " .. Kit.Format.Number(u26.Prices[p175.Key] or p175.Price);
    end;

    for _, v in Products.List do
        if v.Kind == "GamePass" and not (v.Look or v.Retired) then
            table.insert(v172, v);
        end;
    end;

    table.sort(v172, function(p176, p177) -- Line: 794
        -- upvalues: u11 (ref)
        return (u11[p176.Key] or 99) < (u11[p177.Key] or 99);
    end);

    for i, v in v172 do
        productCard(u171, v, i, "Passes");
    end;

    if u26.Cards.VIP then
        u26.Best = ShopArt.bestValue(u26.Cards.VIP.Face, 15);
        u26.Cards.VIP.Slot.ZIndex = 9;
        u171.Frame.ZIndex = 8;
    end;

    u26.cashTitle = ShopArt.header(Passes, "Jazz Cash", 3, "Cash");
    u26.packGrid = grid(Passes, 4);
    local v178 = 0;

    for _, v in Products.List do
        if type(v.Grant) == "table" and (v.Grant.JazzCash and not v.Retired) then
            v178 = v178 + 1;
            productCard(u26.packGrid, v, v178, "Cash");
        end;
    end;

    local Moments = u26.Pages.Moments;
    ShopArt.header(Moments, "Stage moments", 1, "Moments", "Saved until they happen.");
    local u179 = grid(Moments, 4);
    u179.Same = true;
    u179.Moments = true;

    for i, v in u12 do
        local v180 = Products.ByKey[v];

        if v180 then
            productCard(u179, v180, i, "Moments");
        end;
    end;

    if u26.Cards.FeaturedDuet and not u26.Cards.FeaturedDuet.DuetSoon then
        u26.New = ShopArt.bestValue(u26.Cards.FeaturedDuet.Face, 15, "NEW!");
        u26.Cards.FeaturedDuet.Slot.ZIndex = 9;
        u179.Frame.ZIndex = 8;
    end;

    u26.songs = ShopSongs.new(u23, u24, u26.Pages.Requests, {
        page = u34,
        body = Body,
        pending = pending,
        price = priceText,
        entitlement = entitlement,
        credit = credit,

        jump = function(p181) -- Line: 851, Name: jump
            -- upvalues: u26 (copy)
            u26.Jump(p181);
        end,

        going = function(p182) -- Line: 854, Name: going
            -- upvalues: u26 (copy)
            local v183;

            if u26.jump == nil then
                v183 = false;
            else
                v183 = u26.jump.To == p182;
            end;

            return v183;
        end
    });

    function u26.PadTarget() -- Line: 861
        -- upvalues: u27 (ref), u2 (ref), u26 (copy), u171 (copy), u179 (copy)
        local Tab = u27.Tab;

        if Tab == u2[1].Id and (u26.bundle.Frame.Visible and u26.bundle.Buy:GetAttribute("Disabled") ~= true) then
            return u26.bundle.Buy;
        end;

        if Tab == "Requests" then
            return u26.songs.Target();
        end;

        if Tab == "Looks" then
            return u26.feature.Buttons[1];
        end;

        local v184;

        if Tab == "Passes" then
            v184 = { u171, u26.packGrid };
        else
            v184 = { u179 };
        end;

        for _, v in v184 do
            for _, v2 in v.Cards do
                if v2.Buy.Visible then
                    return v2.Buy;
                end;
            end;
        end;

        return nil;
    end;

    u26.kits = ShopKits.On();
    u26.looksHead = ShopArt.header(u26.Pages.Looks, "Looks", 0, u26.kits and "Santa" or "Stardust");

    local function lockPage(p185) -- Line: 889
        -- upvalues: u34 (copy)
        u34.ScrollingEnabled = not p185;
    end;

    local function needCash(p186) -- Line: 893
        -- upvalues: u23 (copy), Kit (copy), u27 (ref), u26 (copy)
        u23.Toast(string.format("You need ♪ %s more Jazz Cash.", Kit.Format.Number(p186)), "Info");
        u27.MarkTab("Passes");
        u26.Jump(u26.cashTitle);
    end;

    local v187;

    if u26.kits then
        v187 = ShopKits.new(u23, u24, u26.Pages.Looks, {
            pending = pending,
            profile = profile,
            price = priceText,
            lock = lockPage,
            needCash = needCash
        });
    else
        v187 = ShopFeature.new(u23, u24, u26.Pages.Looks, {
            pending = pending,
            profile = profile,

            price = function(p188) -- Line: 901, Name: price
                -- upvalues: Kit (copy), u26 (copy)
                if p188.Kind == "JazzCash" then
                    return "♪ " .. Kit.Format.Number(p188.Cash);
                end;

                return "R$ " .. Kit.Format.Number(u26.Prices[p188.Key] or p188.Price);
            end,

            needCash = needCash
        });
    end;

    u26.feature = v187;

    for _, v in u26.feature.Buttons do
        table.insert(u26.Sheens, ShopArt.sheen(v));
    end;

    u26.bundle = ShopBundle.new(u23, u24, u34, {
        pending = pending,
        profile = profile,
        price = priceText,
        fetchPrice = fetchPrice,
        lock = lockPage
    });
    table.insert(u26.Sheens, ShopArt.sheen(u26.bundle.Buy));

    function u26.Instrument(p189) -- Line: 918
        -- upvalues: u26 (copy), Kit (copy)
        local ImprovPass = u26.Cards.ImprovPass;

        if not (ImprovPass and ImprovPass.Drawn) or p189 == (u26.sax ~= nil) then
            return;
        end;

        local Main = ImprovPass.Pic:FindFirstChild("Main");

        if p189 then
            if u26.noSax or Kit.LowGraphics() then
                return;
            end;

            local v190 = Kit.instrumentPreview("AltoSax", ImprovPass.Model, 10);
            v190:SetLive(true, false);

            if not v190.Live then
                u26.noSax = true;
                v190:Destroy();

                return;
            end;

            u26.sax = v190;

            if Main then
                Main.Visible = false;
            end;
        else
            u26.sax:Destroy();
            u26.sax = nil;

            if Main then
                Main.Visible = true;
            end;
        end;
    end;

    local function cards() -- Line: 948
        -- upvalues: u179 (copy), u171 (copy), u26 (copy)
        local v191 = {};

        for _, v in { u179, u171, u26.packGrid } do
            for _, v2 in v.Cards do
                table.insert(v191, v2);
            end;
        end;

        return v191;
    end;

    function u26.DrawArt() -- Line: 958
        -- upvalues: u26 (copy), cards (copy), ShopArt (ref), ShopKits (ref), ShopFeature (ref), u24 (copy), MarketplaceService (ref), u1 (ref)
        if u26.artDrawn then
            return;
        end;

        u26.artDrawn = true;
        task.spawn(function() -- Line: 963
            -- upvalues: cards (ref), ShopArt (ref), u26 (ref)
            for _, v in cards() do
                ShopArt.draw(v.Product.Key, v.Pic, v.Art, {
                    Amount = v.Amount ~= nil
                });
                v.Drawn = true;
                task.wait();
            end;

            u26.Watch();
        end);
        local v192;

        if u26.kits then
            v192 = ShopKits.Products();
        else
            v192 = ShopFeature.Products();
        end;

        for _, v in v192 do
            if v.Id ~= 0 then
                if not u24.Mock then
                    task.spawn(function() -- Line: 450
                        -- upvalues: v (copy), MarketplaceService (ref), u26 (ref), u1 (ref)
                        local u193;

                        if v.Kind == "GamePass" then
                            u193 = Enum.InfoType.GamePass;
                        else
                            u193 = Enum.InfoType.Product;
                        end;

                        local success, result = pcall(function() -- Line: 452
                            -- upvalues: MarketplaceService (ref), v (ref), u193 (copy)
                            return MarketplaceService:GetProductInfoAsync(v.Id, u193);
                        end);

                        if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                            u26.Prices[v.Key] = result.PriceInRobux;

                            if u1.Refresh then
                                u1.Refresh();
                            end;
                        end;
                    end);
                end;
            end;
        end;
    end;

    local function sheens() -- Line: 977
        -- upvalues: u26 (copy), Kit (copy), u34 (copy), ShopArt (ref)
        u26.sheenRun = (u26.sheenRun or 0) + 1;
        local sheenRun = u26.sheenRun;
        task.spawn(function() -- Line: 980
            -- upvalues: u26 (ref), sheenRun (copy), Kit (ref), u34 (ref), ShopArt (ref)
            task.wait(1.2);

            while u26.shown and u26.sheenRun == sheenRun do
                u26.BestMotion();

                if not Kit.Reduced() then
                    local v194 = 0;

                    for _, v in u26.Sheens do
                        local Button = v.Button;
                        local Attribute = Button:GetAttribute("Style");

                        if Button.Visible and (Attribute == "Gold" or Attribute == "Ice") and Button:GetAttribute("Disabled") ~= true then
                            local v195 = Button.AbsolutePosition.Y - u34.AbsolutePosition.Y;
                            local v196;

                            if v195 + Button.AbsoluteSize.Y > -0 then
                                v196 = v195 < u34.AbsoluteSize.Y + 0;
                            else
                                v196 = false;
                            end;

                            if v196 then
                                task.delay(v194 * 0.12, ShopArt.sweep, v);
                                v194 = v194 + 1;
                            end;
                        end;
                    end;
                end;

                task.wait(5);
            end;
        end);
    end;

    local function enter() -- Line: 1000
        -- upvalues: Kit (copy), u26 (copy), cards (copy), Theme (copy)
        if Kit.Reduced() then
            return;
        end;

        u26.bundle.Enter();
        u26.feature.Enter();

        for i, v in cards() do
            local Face = v.Face;
            Face.Position = UDim2.new(0.5, 0, 0.5, 20);
            Face.Lift.Scale = 0.95;
            task.delay(Theme.Motion.Stagger * (i + 1), function() -- Line: 1010
                -- upvalues: Kit (ref), Face (copy), Theme (ref)
                Kit.tween(Face, Theme.Motion.Page, {
                    Position = UDim2.fromScale(0.5, 0.5)
                });
                Kit.tween(Face.Lift, Theme.Motion.Page, {
                    Scale = 1
                }, Theme.Motion.EaseBack);
            end);
        end;
    end;

    function u26.OpenPreview() -- Line: 1017
        -- upvalues: ImprovPreview (ref), u23 (copy), u24 (copy), u26 (copy), u34 (copy)
        ImprovPreview.Open(u23, u24, {
            cover = function(p197) -- Line: 1019, Name: cover
                -- upvalues: u26 (ref), u34 (ref)
                u26.covered = p197;
                u34.ScrollingEnabled = not p197;

                if p197 then
                    u26.Instrument(false);

                    return;
                end;

                u26.Watch();
            end
        });
    end;

    function u26.Show(p198) -- Line: 1031
        -- upvalues: u26 (copy), Kit (copy), u34 (copy), ShopArt (ref), enter (copy), ImprovPreview (ref)
        if u26.shown == p198 then
            return;
        end;

        u26.shown = p198;
        u26.feature.SetOpen(p198);
        u26.bundle.SetOpen(p198);
        u26.songs.SetOpen(p198);

        if not p198 then
            ImprovPreview.Close();
            u26.Instrument(false);
            u26.BestMotion();

            return;
        end;

        u26.noSax = nil;
        u26.laidOut = nil;
        u26.Layout();
        u26.DrawArt();
        u26.Watch();
        task.delay(0.1, u26.Watch);
        u26.sheenRun = (u26.sheenRun or 0) + 1;
        local sheenRun = u26.sheenRun;
        task.spawn(function() -- Line: 980
            -- upvalues: u26 (ref), sheenRun (copy), Kit (ref), u34 (ref), ShopArt (ref)
            task.wait(1.2);

            while u26.shown and u26.sheenRun == sheenRun do
                u26.BestMotion();

                if not Kit.Reduced() then
                    local v199 = 0;

                    for _, v in u26.Sheens do
                        local Button = v.Button;
                        local Attribute = Button:GetAttribute("Style");

                        if Button.Visible and (Attribute == "Gold" or Attribute == "Ice") and Button:GetAttribute("Disabled") ~= true then
                            local v200 = Button.AbsolutePosition.Y - u34.AbsolutePosition.Y;
                            local v201;

                            if v200 + Button.AbsoluteSize.Y > -0 then
                                v201 = v200 < u34.AbsoluteSize.Y + 0;
                            else
                                v201 = false;
                            end;

                            if v201 then
                                task.delay(v199 * 0.12, ShopArt.sweep, v);
                                v199 = v199 + 1;
                            end;
                        end;
                    end;
                end;

                task.wait(5);
            end;
        end);
        enter();
    end;

    function u1.Refresh() -- Line: 1056
        -- upvalues: State (copy), u26 (copy), Kit (copy), Encore (ref), statusLine (ref), Duet (ref), GuiService (ref), u23 (copy), u27 (ref), u25 (copy)
        local _ = State.Profile;
        u26.ShowCash();
        u26.feature.Refresh();
        u26.bundle.Refresh();
        local v202 = 0;
        local v203 = nil;
        local v204 = false;

        for i, v in u26.Cards do
            local Product = v.Product;

            if Product.Grant then
                local v205 = Product.Grant.JazzCash / math.max(1, u26.Prices[i] or Product.Price);

                if v202 < v205 then
                    v203 = i;
                    v202 = v205;
                    v204 = false;
                elseif v205 == v202 then
                    v204 = true;
                end;
            end;
        end;

        for i, v in u26.Cards do
            local Product = v.Product;
            local v206;

            if Product.Kind == "GamePass" then
                v206 = State.HasPass(i) == true;
            else
                v206 = false;
            end;

            local Entitlements = (State.Profile or {}).Entitlements;
            local v207 = Entitlements and (Entitlements[i] or 0) or 0;

            if v.Flag then
                local v208;

                if i == v203 then
                    v208 = not v204 and #u26.packGrid.Cards > 1;
                else
                    v208 = false;
                end;

                v.Flag.Visible = v208;
            end;

            if not v.Buy:GetAttribute("Pending") then
                if v206 then
                    Kit.setButtonText(v.Buy, "✓ Owned");
                    Kit.setStyle(v.Buy, "Secondary");
                    Kit.setEnabled(v.Buy, false);
                    v.Status.Text = "";
                elseif v.Buy2 then
                    local RefreshCard = Encore.RefreshCard;
                    local Credits = (State.Profile or {}).Credits;
                    local v209;

                    if Credits then
                        v209 = Credits[i] or nil;
                    else
                        v209 = nil;
                    end;

                    local v210;

                    if Product.Kind == "JazzCash" then
                        v210 = "♪ " .. Kit.Format.Number(Product.Cash);
                    else
                        v210 = "R$ " .. Kit.Format.Number(u26.Prices[Product.Key] or Product.Price);
                    end;

                    RefreshCard(Kit, v, v207, v209, v210);
                    local Credits2 = (State.Profile or {}).Credits;
                    v.Status.Text = Encore.StatusLine(v207, Credits2 and Credits2[i] or nil, statusLine);
                elseif v.DuetCard then
                    local RefreshCard = Duet.RefreshCard;
                    local Credits = (State.Profile or {}).Credits;
                    local v211;

                    if Credits then
                        v211 = Credits[i] or nil;
                    else
                        v211 = nil;
                    end;

                    local v212;

                    if Product.Kind == "JazzCash" then
                        v212 = "♪ " .. Kit.Format.Number(Product.Cash);
                    else
                        v212 = "R$ " .. Kit.Format.Number(u26.Prices[Product.Key] or Product.Price);
                    end;

                    RefreshCard(Kit, v, v207, v211, v212);
                    local Credits2 = (State.Profile or {}).Credits;
                    v.Status.Text = Duet.StatusLine(v207, Credits2 and Credits2[i] or nil, statusLine);
                elseif Product.Soon then
                    Kit.setButtonText(v.Buy, "Coming soon");
                    Kit.setStyle(v.Buy, "Ghost");
                    Kit.setEnabled(v.Buy, false);
                    local Credits = (State.Profile or {}).Credits;
                    v.Status.Text = statusLine(v207, Credits and Credits[i] or nil);
                elseif Product.Id == 0 then
                    Kit.setButtonText(v.Buy, "Coming soon");
                    Kit.setStyle(v.Buy, "Ghost");
                    Kit.setEnabled(v.Buy, false);
                    local Credits = (State.Profile or {}).Credits;
                    v.Status.Text = statusLine(v207, Credits and Credits[i] or nil);
                else
                    local setButtonText = Kit.setButtonText;
                    local Buy = v.Buy;
                    local v213;

                    if Product.Kind == "JazzCash" then
                        v213 = "♪ " .. Kit.Format.Number(Product.Cash);
                    else
                        v213 = "R$ " .. Kit.Format.Number(u26.Prices[Product.Key] or Product.Price);
                    end;

                    setButtonText(Buy, "Buy · " .. v213);
                    Kit.setStyle(v.Buy, "Gold");
                    Kit.setEnabled(v.Buy, true);
                    local Status = v.Status;
                    local v214;

                    if Product.Kind == "GamePass" then
                        v214 = "";
                    else
                        local Credits = (State.Profile or {}).Credits;
                        v214 = statusLine(v207, Credits and Credits[i] or nil);
                    end;

                    Status.Text = v214;
                end;

                v.Status.Visible = v.Status.Text ~= "";
                v.Desc.Visible = not v.Status.Visible;

                if v206 ~= (v.Owned == true) then
                    v.Owned = v206;

                    if v206 and GuiService.SelectedObject == v.Buy then
                        task.defer(u23.FocusWindow, u27, true);
                    end;

                    v.Buy.Visible = not v206;
                    v.Plate.Visible = v206;
                    local Edge = v.Edge;
                    local v215;

                    if v206 then
                        v215 = Color3.fromRGB(255, 226, 150);
                    else
                        v215 = v.Palette.Edge;
                    end;

                    Edge.Color = v215;
                    v.Edge.Thickness = v206 and 3 or 2;
                    v.Edge.Transparency = v206 and 0 or 0.3;
                end;

                v.Test.Visible = u25 and not v206;
            end;
        end;

        if u26.Best then
            u26.Best.Frame.Visible = State.HasPass("VIP") ~= true;
            u26.BestMotion();
        end;

        u26.songs.Refresh();
    end;

    local function baseSize(p216) -- Line: 1140
        local v217 = p216;
        local v218 = 1;

        while p216 and p216:IsA("GuiBase2d") do
            local v219 = p216:FindFirstChildOfClass("UIScale");

            if v219 then
                v218 = v218 * v219.Scale;
            end;

            p216 = p216.Parent;
        end;

        local v220 = v217.AbsoluteSize.X / math.max(v218, 0.01) + 0.5;
        local math_floor_ret = math.floor(v220);
        local v221 = v217.AbsoluteSize.Y / math.max(v218, 0.01) + 0.5;

        return math_floor_ret, math.floor(v221);
    end;

    local function linesOf(u222, u223) -- Line: 1154
        -- upvalues: Kit (copy), TextService (ref)
        local math_max_ret = math.max(15, Kit.MinText);
        local success, result = pcall(function() -- Line: 1156
            -- upvalues: TextService (ref), math_max_ret (copy), u222 (copy), u223 (copy)
            local function high(p224, p225) -- Line: 1157
                -- upvalues: TextService (ref), math_max_ret (ref)
                return TextService:GetTextSize(p224, math_max_ret, Enum.Font.BuilderSans, Vector2.new(p225, 100000)).Y;
            end;

            local Y = TextService:GetTextSize(u222, math_max_ret, Enum.Font.BuilderSans, Vector2.new(u223 * 0.94, 100000)).Y;
            local Y2 = TextService:GetTextSize("Hg", math_max_ret, Enum.Font.BuilderSans, Vector2.new(100000, 100000)).Y;
            local v226 = Y / math.max(1, Y2) + 0.5;

            return math.floor(v226);
        end);

        return not success and 2 or math.clamp(result, 1, 4);
    end;

    local function fit(p227, p228, p229) -- Line: 1164
        -- upvalues: u89 (copy), u1 (ref), u26 (copy), Kit (copy), TextService (ref)
        local math_max_ret = math.max(1, #p227.Cards);
        local v230 = "Tall";
        local v231 = u89 + 266;
        local v232;

        if p229 < 300 or p228 < 560 then
            v231 = u89 + 140;
            local math_floor_ret = math.floor((p228 + 12) / 300);
            v232 = math.clamp(math_floor_ret, 1, math_max_ret);
            v230 = "Row";
        else
            local math_floor_ret = math.floor((p228 + 12) / 242);
            local math_max_ret2 = math.max(1, math_floor_ret);
            local v233 = math_max_ret / math.ceil(math_max_ret / math_max_ret2);
            local math_ceil_ret = math.ceil(v233);
            v232 = math.clamp(math_ceil_ret, 1, math_max_ret2);

            if math_max_ret <= 2 and (p228 - 12) / 2 >= 400 then
                v231 = u89 + 190;
                v232 = 2;
                v230 = "Wide";
            elseif math_max_ret == 3 and v232 == 2 then
                v231 = u89 + 140;
                v232 = 1;
                v230 = "Row";
            end;
        end;

        local v234, v235;

        if p227.Moments then
            local v236;
            v234, v235, v236 = u1.MomentsLayout(p228, p229, math_max_ret);

            if v234 then
                v231 = v236 + u89;
            else
                v234 = v230;
                v235 = v232;
            end;
        else
            v234 = v230;
            v235 = v232;
        end;

        local v237 = v231 + u26.GiftRow(p227.Gifts);
        local math_floor_ret = math.floor((p228 - (v235 - 1) * 12) / v235);
        local v238;

        if p227.Same then
            local u239;

            if v234 == "Tall" then
                u239 = math_floor_ret - 24;
            else
                local v240;

                if v234 == "Wide" then
                    v240 = math.floor(math_floor_ret * 0.44);
                else
                    local math_clamp_ret = math.clamp(math_floor_ret * 0.32, 92, 150);
                    v240 = math.floor(math_clamp_ret);
                end;

                u239 = math_floor_ret - (6 + v240 + 14 + 12);
            end;

            v238 = 2;

            for _, v in p227.Cards do
                local Text = v.Desc.Text;
                local math_max_ret2 = math.max(15, Kit.MinText);
                local success, result = pcall(function() -- Line: 1156
                    -- upvalues: TextService (ref), math_max_ret2 (copy), Text (copy), u239 (copy)
                    local function _(p241, p242) -- Line: 1157
                        -- upvalues: TextService (ref), math_max_ret2 (ref)
                        return TextService:GetTextSize(p241, math_max_ret2, Enum.Font.BuilderSans, Vector2.new(p242, 100000)).Y;
                    end;

                    local Y = TextService:GetTextSize(Text, math_max_ret2, Enum.Font.BuilderSans, Vector2.new(u239 * 0.94, 100000)).Y;
                    local Y2 = TextService:GetTextSize("Hg", math_max_ret2, Enum.Font.BuilderSans, Vector2.new(100000, 100000)).Y;
                    local v243 = Y / math.max(1, Y2) + 0.5;

                    return math.floor(v243);
                end);
                local v244 = not success and 2 or math.clamp(result, 1, 4);
                v238 = math.max(v238, v244);
            end;

            v237 = v237 + (v238 - 2) * 18;
        else
            v238 = nil;
        end;

        for i, v in p227.Cards do
            local v245 = (i - 1) % v235;
            local v246;

            if v235 == 2 and i == math_max_ret then
                v246 = v245 == 0;
            else
                v246 = false;
            end;

            local v247;

            if v246 then
                v247 = math_floor_ret * 2 + 12;
            else
                v247 = math_floor_ret;
            end;

            local Slot = v.Slot;
            local Slot2 = v.Slot;
            local UDim2_fromOffset_ret = UDim2.fromOffset(v245 * (math_floor_ret + 12), (i - 1) // v235 * (v237 + 12));
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(v247, v237);
            Slot.Position = UDim2_fromOffset_ret;
            Slot2.Size = UDim2_fromOffset_ret2;
            local v248;

            if v246 then
                v248 = math_floor_ret - 6;
            else
                v248 = nil;
            end;

            u26.Place(v, v234, v247, v237, v238, v248);
        end;

        local math_ceil_ret = math.ceil(math_max_ret / v235);
        p227.Frame.Size = UDim2.new(1, 0, 0, math_ceil_ret * v237 + (math_ceil_ret - 1) * 12);
    end;

    local function layout() -- Line: 1215
        -- upvalues: baseSize (copy), Body (copy), Kit (copy), u26 (copy), fit (copy)
        local v249, v250 = baseSize(Body);
        local table_concat_ret = table.concat({ Kit.Scale, Kit.MinTouch, Kit.MinText }, "|");
        local laidOut = u26.laidOut;

        if v249 < 60 or laidOut and (laidOut.Key == table_concat_ret and (math.abs(laidOut.W - v249) <= 2 and math.abs(laidOut.H - v250) <= 2)) then
            return;
        end;

        u26.laidOut = {
            Key = table_concat_ret,
            W = v249,
            H = v250
        };
        local v251 = v249 - 26;
        u26.looksHead.Visible = v250 >= 340;
        local v252 = u26.feature.Layout(v251, v250);
        local Layout = u26.bundle.Layout;
        local v253;

        if u26.kits then
            v253 = u26.feature.BannerH;
        else
            v253 = math.floor((v252 - (u26.feature.TagRoom or 0)) / 2 + 0.5);
        end;

        Layout(v251, v250, v253);

        for _, v in u26.Grids do
            fit(v, v251, v250);
        end;

        u26.songs.Layout(v251, v250);
    end;

    u26.Layout = layout;
    Body:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
    Kit.Resized:Connect(layout);
    layout();
    State.PassesChanged:Connect(function() -- Line: 1242
        -- upvalues: u27 (ref), u1 (ref)
        if u27.IsOpen() then
            u1.Refresh();
        end;
    end);
    State.ProfileChanged:Connect(function() -- Line: 1247
        -- upvalues: u27 (ref), u1 (ref)
        if u27.IsOpen() then
            u1.Refresh();
        end;
    end);
    u1.Window = u27;
    u27.MarkTab(u2[1].Id);

    function u1.DevState() -- Line: 1256
        -- upvalues: u2 (ref), u26 (copy), u34 (copy), u27 (ref), sectionInView (copy)
        local v254 = {};

        for _, v in u2 do
            v254[v.Id] = math.floor(u26.Pages[v.Id].AbsolutePosition.Y - u34.AbsolutePosition.Y + u34.CanvasPosition.Y + 0.5);
        end;

        local v255 = {
            Tab = u27.Tab,
            InView = sectionInView(),
            Y = math.floor(u34.CanvasPosition.Y + 0.5)
        };
        local v256 = math.max(0, u34.AbsoluteCanvasSize.Y - u34.AbsoluteSize.Y) + 0.5;
        v255.MaxY = math.floor(v256);
        v255.View = math.floor(u34.AbsoluteSize.Y + 0.5);
        v255.Tops = v254;
        v255.Jumping = u26.jump ~= nil;
        v255.Featured = u26.feature.DevState();
        v255.Bundle = u26.bundle.DevState();
        v255.Instrument = u26.sax ~= nil;
        v255.Songs = u26.songs.DevState();
        v255.Open = u26.shown == true;
        v255.BestValue = u26.Best and {
            Shown = u26.Best.Frame.Visible,
            Moving = u26.Best.On
        } or nil;

        return v255;
    end;
end;

return u1;