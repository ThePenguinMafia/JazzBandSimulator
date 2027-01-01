-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Chairs = require(Shared.Chairs);
local Config = require(Shared.Config);
local Timing = require(Shared.Timing);
local ImprovLock = require(script.Parent.ImprovLock);
local FireWord = require(script.Parent:WaitForChild("FireWord"));
local DiffLock = require(script.Parent:WaitForChild("DiffLock"));
local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(78, 78, 80);
local Color3_fromRGB_ret2 = Color3.fromRGB(104, 104, 107);
local Color3_fromRGB_ret3 = Color3.fromRGB(176, 176, 178);

local function instrumentId(p2, p3) -- Line: 39
    if p3 and (p3.Variants and p3.Variants[p2.Id]) then
        return p3.Variants[p2.Id];
    end;

    return p2.Default;
end;

local function soloChoice(p4, p5, p6) -- Line: 50
    return p4.WantSolos == false and "None" or (p6 == "Improv" and p5 and "Improv" or (p6 == "Written" and "Written" or (p4.PreferImprov == true and p5 and "Improv" or "Written")));
end;

function u1.Start(u7, u8) -- Line: 65
    -- upvalues: Timing (copy), Config (copy), Chairs (copy), u1 (copy), TweenService (copy), DiffLock (copy), FireWord (copy), ImprovLock (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy)
    local Kit = u7.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u8.State;
    local LocalUserId = Kit.LocalUserId;
    local u9 = "ALTO_LEAD";
    local u10 = nil;
    local u11 = false;

    local function joinDifficulty() -- Line: 78
        -- upvalues: Timing (ref), u8 (copy), Config (ref)
        return Timing.CurrentDifficultyId(u8.Settings.Get().Difficulty) or Config.DefaultDifficulty;
    end;

    local u12 = Timing.CurrentDifficultyId(u8.Settings.Get().Difficulty) or Config.DefaultDifficulty;
    local u13 = false;
    local u14 = {};
    local Section = Chairs.ById[u9].Section;
    local u15 = {};
    local u16 = {};
    local u17 = {};
    local os_clock_ret = os.clock();
    local u18 = State.HasPass("ImprovPass");
    local u19 = 0;
    local u20 = false;
    State.PassesChanged:Connect(function() -- Line: 95
        -- upvalues: u19 (ref), State (copy), u18 (ref), os_clock_ret (copy), u20 (ref)
        u19 = u19 + 1;
        local v21 = State.HasPass("ImprovPass");

        if v21 and not (u18 or u19 < 2 and os.clock() - os_clock_ret <= 10) then
            u20 = true;
        end;

        u18 = v21;
    end);
    local u22 = nil;
    u22 = u7.Window({
        Name = "Band",
        Title = "Join the Band",
        Subtitle = "Pick a difficulty and an instrument.",
        NarrowMaxH = 780,
        MaxSize = Vector2.new(1040, 600),

        Selection = function() -- Line: 108, Name: Selection
            -- upvalues: u14 (copy), u9 (ref)
            return u14[u9] and u14[u9].Button;
        end,

        OnOpen = function(p23) -- Line: 111, Name: OnOpen
            -- upvalues: Chairs (ref), u9 (ref), State (copy), u1 (ref), u13 (ref), u22 (ref), Kit (copy), u12 (ref), Timing (ref), u8 (copy), Config (ref)
            if p23 and (p23.Chair and Chairs.ById[p23.Chair]) then
                u9 = p23.Chair;
            else
                u9 = State.MySavedChair() or (State.MyChair() or State.MyNext() or (u1.FirstOpen(Chairs.ById[u9].Section, u9) or u9));
            end;

            u1.ShowChair(u9);
            u13 = false;
            u22.Subtitle.Text = (State.MyChair() or State.MySavedChair()) and "Pick an open chair to switch to it." or "Pick a difficulty and an instrument.";

            if Kit.Compact and (u1.ShowSheet and not (p23 and p23.Chair)) then
                u1.ShowSheet(false);
            end;

            u12 = Timing.CurrentDifficultyId(u8.Settings.Get().Difficulty) or Config.DefaultDifficulty;
            u1.Wake();
            u1.Refresh(true);
        end,

        OnClose = function() -- Line: 129, Name: OnClose
            -- upvalues: u1 (ref)
            u1.Sleep();
        end
    });
    local Body = u22.Body;
    local u24 = new("Frame", {
        Name = "DifficultyBar",
        BackgroundTransparency = 1,
        ZIndex = 7,
        Size = UDim2.new(1, 0, 0, 114),
        Parent = Body
    });

    local function choiceRow(p25, p26) -- Line: 139
        -- upvalues: Kit (copy), u24 (copy), new (copy)
        local v27 = Kit.text({
            Font = "Display",
            Size = 16,
            Color = "Accent",
            Z = 8,
            Wrap = false,
            Name = "Label_" .. p25,
            Text = p26,
            Dim = UDim2.fromOffset(118, 40),
            Parent = u24
        });
        local v28 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 8,
            Name = p25,
            Size = UDim2.new(1, 0, 0, 40),
            Parent = u24
        });
        local v29 = Kit.grid(UDim2.fromOffset(110, 40), 6);
        v29.HorizontalAlignment = Enum.HorizontalAlignment.Left;
        v29.Parent = v28;

        return {
            Label = v27,
            Grid = v28,
            Cells = v29
        };
    end;

    local u30 = choiceRow("Difficulty", "DIFFICULTY");
    u17.diffBlurb = Kit.text({
        Name = "Blurb",
        Text = "",
        Size = 14,
        Color = "TextDim",
        Z = 8,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, 0, 0, 20),
        Parent = u24
    });
    local u31 = choiceRow("Sections", "INSTRUMENT");
    local u32 = Kit.scroll({
        Name = "Chairs",
        Kind = "List",
        Pos = UDim2.fromOffset(0, 126),
        Size = UDim2.new(0.63, -10, 1, -126),
        Parent = Body
    });
    u32.ZIndex = 7;
    u32.ScrollBarThickness = 8;
    local v33 = Kit.list(Enum.FillDirection.Vertical, 14);
    v33.Parent = u32;
    Kit.pad(4, 12, 12, 4).Parent = u32;
    Kit.ownCanvasY(u32, v33);
    local u34 = Kit.panel({
        Name = "Details",
        Color = "PanelLift",
        Z = 7,
        StrokeTransparency = 0.4,
        Pos = UDim2.new(0.63, 0, 0, 0),
        Size = UDim2.new(0.37, 0, 1, 0),
        Parent = Body,
        Radius = Theme.Radius.Medium
    });
    u34.Active = true;

    local function makeCard(u35, p36, p37) -- Line: 166
        -- upvalues: new (copy), Kit (copy), Theme (copy), u10 (ref), u13 (ref), u1 (ref), u14 (copy)
        local v38 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 8,
            Name = u35.Id,
            LayoutOrder = p37,
            Parent = p36
        });
        local v39 = Kit.panel({
            Name = "Card",
            Color = "PanelLift",
            Z = 8,
            StrokeTransparency = 0.5,
            Clip = false,
            Size = UDim2.fromScale(1, 1),
            Radius = Theme.Radius.Medium,
            Parent = v38
        });
        local u40 = new("UIScale", {
            Scale = 1,
            Parent = v39
        });
        local v41 = new("Frame", {
            Name = "Stack",
            BackgroundTransparency = 1,
            ZIndex = 9,
            Size = UDim2.fromScale(1, 1),
            Parent = v39
        }, { Kit.list(Enum.FillDirection.Vertical, 1, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center) });
        local v42 = Kit.text({
            Name = "ChairName",
            Font = "BodyBold",
            Size = 24,
            Order = 1,
            Z = 9,
            Truncate = true,
            Wrap = false,
            Text = u35.Short,
            Dim = UDim2.new(1, -16, 0, 30),
            X = Enum.TextXAlignment.Center,
            Parent = v41
        });
        Kit.scaleDown(v42, 13);
        local v43 = new("Frame", {
            Name = "Who",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            ZIndex = 9,
            Size = UDim2.new(1, -16, 0, 22),
            Parent = v41
        }, { Kit.list(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center) });
        local v44 = Kit.portrait({
            Size = 20,
            Z = 9,
            Parent = v43
        });
        v44.LayoutOrder = 1;
        local v45 = Kit.text({
            Name = "Player",
            Text = "",
            Font = "BodyMedium",
            Size = 16,
            Color = "Text",
            Order = 2,
            Z = 9,
            Truncate = true,
            Wrap = false,
            Dim = UDim2.new(0, 0, 1, 0),
            Auto = Enum.AutomaticSize.X,
            X = Enum.TextXAlignment.Center,
            Parent = v43
        });
        local v46 = new("UISizeConstraint", {
            Name = "NameMax",
            MaxSize = Vector2.new(140, 40),
            Parent = v45
        });
        local v47 = new("TextButton", {
            Name = "Hit",
            Text = "",
            BackgroundTransparency = 1,
            ZIndex = 14,
            Selectable = true,
            Size = UDim2.fromScale(1, 1),
            SelectionImageObject = Kit.SelectionRing,
            Parent = v38
        });
        local u48 = {
            Holder = v38,
            Card = v39,
            Tilt = u40,
            Name = v42,
            Now = v45,
            NowMax = v46,
            Button = v47,
            Chair = u35,
            Index = p37,
            Portrait = v44,
            Stroke = v39:FindFirstChildOfClass("UIStroke")
        };

        local function hover(p49) -- Line: 186
            -- upvalues: u48 (copy), u10 (ref), u35 (copy), Kit (ref), u40 (copy), Theme (ref)
            if p49 and u48.Taken then
                u10 = u35.Id;

                return;
            end;

            if not p49 then
                Kit.tween(u40, Theme.Motion.Hover, {
                    Scale = 1
                });

                if u10 == u35.Id then
                    u10 = nil;
                end;

                return;
            end;

            Kit.tween(u40, Theme.Motion.Hover, {
                Scale = 1.04
            });
            Kit.sound("Hover");
            u10 = u35.Id;
        end;

        v47.MouseEnter:Connect(function() -- Line: 200
            -- upvalues: u48 (copy), u10 (ref), u35 (copy), Kit (ref), u40 (copy), Theme (ref)
            if u48.Taken then
                u10 = u35.Id;

                return;
            end;

            Kit.tween(u40, Theme.Motion.Hover, {
                Scale = 1.04
            });
            Kit.sound("Hover");
            u10 = u35.Id;
        end);
        v47.MouseLeave:Connect(function() -- Line: 203
            -- upvalues: Kit (ref), u40 (copy), Theme (ref), u10 (ref), u35 (copy)
            Kit.tween(u40, Theme.Motion.Hover, {
                Scale = 1
            });

            if u10 == u35.Id then
                u10 = nil;
            end;
        end);
        v47.MouseButton1Down:Connect(function() -- Line: 207
            -- upvalues: Kit (ref), u40 (copy), Theme (ref)
            Kit.tween(u40, Theme.Motion.Press, {
                Scale = 0.96
            });
        end);
        v47.MouseButton1Up:Connect(function() -- Line: 210
            -- upvalues: Kit (ref), u40 (copy), Theme (ref), u10 (ref), u35 (copy), u48 (copy)
            Kit.tween(u40, Theme.Motion.Hover, {
                Scale = u10 == u35.Id and not u48.Taken and 1.04 or 1
            }, Theme.Motion.EaseBack);
        end);
        v47.SelectionGained:Connect(function() -- Line: 213
            -- upvalues: u48 (copy), u10 (ref), u35 (copy), Kit (ref), u40 (copy), Theme (ref)
            if u48.Taken then
                u10 = u35.Id;

                return;
            end;

            Kit.tween(u40, Theme.Motion.Hover, {
                Scale = 1.04
            });
            Kit.sound("Hover");
            u10 = u35.Id;
        end);
        v47.SelectionLost:Connect(function() -- Line: 216
            -- upvalues: Kit (ref), u40 (copy), Theme (ref), u10 (ref), u35 (copy)
            Kit.tween(u40, Theme.Motion.Hover, {
                Scale = 1
            });

            if u10 == u35.Id then
                u10 = nil;
            end;
        end);
        v47.Activated:Connect(function() -- Line: 219
            -- upvalues: Kit (ref), u13 (ref), u1 (ref), u35 (copy)
            Kit.sound("Click");
            u13 = true;
            u1.Select(u35.Id, true);
        end);
        u14[u35.Id] = u48;

        return u48;
    end;

    for i, v in Chairs.Sections do
        local v50 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 7,
            Name = v.Id,
            Size = UDim2.new(1, 0, 0, 0),
            LayoutOrder = i,
            Parent = u32
        });
        local v51 = Kit.text({
            Name = "SectionName",
            Font = "Display",
            Size = 18,
            Color = "Accent",
            Z = 8,
            Wrap = false,
            Text = string.upper(v.Name),
            Dim = UDim2.new(1, 0, 0, 34),
            Parent = v50
        });
        local v52 = new("Frame", {
            Name = "Cards",
            BackgroundTransparency = 1,
            ZIndex = 7,
            Size = UDim2.new(1, 0, 0, 0),
            Parent = v50
        });
        local v53 = Kit.grid(UDim2.fromOffset(180, 84), 12);
        v53.HorizontalAlignment = Enum.HorizontalAlignment.Left;
        v53.Parent = v52;
        local u54 = v;
        local v55 = 0;

        for _, v2 in Chairs.List do
            if v2.Section == u54.Id then
                v55 = v55 + 1;
                makeCard(v2, v52, v55);
            end;
        end;

        local v57 = Kit.button({
            Style = "Ghost",
            TextSize = 17,
            Z = 9,
            Name = "Section_" .. u54.Id,
            Text = u54.Name,
            Order = i,
            Parent = u31.Grid,

            OnClick = function() -- Line: 242, Name: OnClick
                -- upvalues: u1 (ref), u54 (copy), u9 (ref), Chairs (ref)
                u1.ShowSection(u54.Id);
                local v56;

                if Chairs.ById[u9].Section == u54.Id then
                    v56 = u9;
                else
                    v56 = nil;
                end;

                u9 = u1.FirstOpen(u54.Id, v56) or u1.FirstIn(u54.Id);
                u1.Refresh(u54.Id);
            end
        });
        local Label = v57.Label;
        local Label2 = v57.Label;
        local UDim2_new_ret = UDim2.new(1, -8, 1, 0);
        local UDim2_fromOffset_ret = UDim2.fromOffset(4, 0);
        Label.Size = UDim2_new_ret;
        Label2.Position = UDim2_fromOffset_ret;
        Kit.scaleDown(v57.Label, 12);
        u15[u54.Id] = {
            Y = 0,
            HeadH = 34,
            CellH = 84,
            Cols = 3,
            Button = v57,
            Group = v50,
            Header = v51,
            Grid = v52,
            Layout = v53,
            Count = v55
        };
    end;

    function u1.MarkSection(p58) -- Line: 254
        -- upvalues: Section (ref), u15 (copy), Kit (copy)
        Section = p58;

        for i, v in u15 do
            local v59 = i == p58;

            if v.On ~= v59 then
                v.On = v59;
                Kit.setStyle(v.Button, v59 and "Gold" or "Ghost");
            end;
        end;
    end;

    local u60 = 0;
    local u61 = false;
    local u62 = nil;
    local u63 = nil;

    local function maxScroll() -- Line: 269
        -- upvalues: u32 (copy)
        return math.max(0, u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y);
    end;

    local function holdHere() -- Line: 272
        -- upvalues: u60 (ref), u63 (ref), u61 (ref), u62 (ref), u32 (copy)
        u60 = u60 + 1;

        if u63 then
            u63:Cancel();
            u63 = nil;
        end;

        u61 = false;
        u62 = u32.CanvasPosition.Y;
    end;

    local function scrollTo(u64, p65) -- Line: 280
        -- upvalues: u60 (ref), u63 (ref), u61 (ref), u62 (ref), u32 (copy), Kit (copy), Theme (copy), TweenService (ref)
        u60 = u60 + 1;

        if u63 then
            u63:Cancel();
            u63 = nil;
        end;

        u61 = false;
        u62 = u32.CanvasPosition.Y;
        local u66 = u60;
        u61 = true;

        local function target() -- Line: 284
            -- upvalues: u64 (copy), Kit (ref), u32 (ref)
            local Vector2_new = Vector2.new;
            local v67 = u64 * math.max(Kit.Scale or 1, 0.01);
            local math_max_ret = math.max(0, u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y);

            return Vector2_new(0, (math.clamp(v67, 0, math_max_ret)));
        end;

        if p65 or Kit.Reduced() then
            local Vector2_new = Vector2.new;
            local v68 = u64 * math.max(Kit.Scale or 1, 0.01);
            local math_max_ret = math.max(0, u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y);
            u32.CanvasPosition = Vector2_new(0, (math.clamp(v68, 0, math_max_ret)));
            task.delay(Theme.Motion.Open + 0.1, function() -- Line: 290
                -- upvalues: u66 (copy), u60 (ref), u32 (ref), u64 (copy), Kit (ref), u63 (ref), u61 (ref), u62 (ref)
                if u66 == u60 then
                    local Vector2_new2 = Vector2.new;
                    local v69 = u64 * math.max(Kit.Scale or 1, 0.01);
                    local math_max_ret2 = math.max(0, u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y);
                    u32.CanvasPosition = Vector2_new2(0, (math.clamp(v69, 0, math_max_ret2)));
                    u60 = u60 + 1;

                    if u63 then
                        u63:Cancel();
                        u63 = nil;
                    end;

                    u61 = false;
                    u62 = u32.CanvasPosition.Y;
                end;
            end);

            return;
        end;

        local TweenInfo_new_ret = TweenInfo.new(Theme.Motion.Medium, Theme.Motion.EaseOut);
        local v70 = {};
        local Vector2_new = Vector2.new;
        local v71 = u64 * math.max(Kit.Scale or 1, 0.01);
        local math_max_ret = math.max(0, u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y);
        v70.CanvasPosition = Vector2_new(0, (math.clamp(v71, 0, math_max_ret)));
        local v72 = TweenService:Create(u32, TweenInfo_new_ret, v70);
        u63 = v72;
        v72.Completed:Connect(function() -- Line: 299
            -- upvalues: u66 (copy), u60 (ref), u63 (ref), u61 (ref), u62 (ref), u32 (ref)
            if u66 == u60 then
                u60 = u60 + 1;

                if u63 then
                    u63:Cancel();
                    u63 = nil;
                end;

                u61 = false;
                u62 = u32.CanvasPosition.Y;
            end;
        end);
        v72:Play();
    end;

    function u1.ShowSection(p73, p74) -- Line: 307
        -- upvalues: u1 (ref), scrollTo (copy), u15 (copy)
        u1.MarkSection(p73);
        scrollTo(u15[p73].Y - 4, p74);
    end;

    function u1.ShowChair(p75) -- Line: 312
        -- upvalues: u14 (copy), u15 (copy), Chairs (ref), u1 (ref), u32 (copy), Kit (copy), u60 (ref), u63 (ref), u61 (ref), u62 (ref), Theme (copy)
        local v76 = u14[p75];
        local v77 = u15[Chairs.ById[p75].Section];
        u1.MarkSection(Chairs.ById[p75].Section);
        local v78 = math.ceil(v76.Index / v77.Cols) - 1;
        local v79 = v77.Y + v77.HeadH + v78 * (v77.CellH + 12);
        local v80 = u32.AbsoluteWindowSize.Y / math.max(Kit.Scale or 1, 0.01);
        local u81;

        if v78 > 0 and v80 < v79 + v77.CellH - v77.Y then
            u81 = v79 - 4;
        else
            u81 = v77.Y - 4;
        end;

        u60 = u60 + 1;

        if u63 then
            u63:Cancel();
            u63 = nil;
        end;

        u61 = false;
        u62 = u32.CanvasPosition.Y;
        local u82 = u60;
        u61 = true;

        local function _() -- Line: 284
            -- upvalues: u81 (copy), Kit (ref), u32 (ref)
            local Vector2_new = Vector2.new;
            local v83 = u81 * math.max(Kit.Scale or 1, 0.01);
            local math_max_ret = math.max(0, u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y);

            return Vector2_new(0, (math.clamp(v83, 0, math_max_ret)));
        end;

        local Vector2_new = Vector2.new;
        local v84 = u81 * math.max(Kit.Scale or 1, 0.01);
        local math_max_ret = math.max(0, u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y);
        u32.CanvasPosition = Vector2_new(0, (math.clamp(v84, 0, math_max_ret)));
        task.delay(Theme.Motion.Open + 0.1, function() -- Line: 290
            -- upvalues: u82 (copy), u60 (ref), u32 (ref), u81 (copy), Kit (ref), u63 (ref), u61 (ref), u62 (ref)
            if u82 == u60 then
                local Vector2_new2 = Vector2.new;
                local v85 = u81 * math.max(Kit.Scale or 1, 0.01);
                local math_max_ret2 = math.max(0, u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y);
                u32.CanvasPosition = Vector2_new2(0, (math.clamp(v85, 0, math_max_ret2)));
                u60 = u60 + 1;

                if u63 then
                    u63:Cancel();
                    u63 = nil;
                end;

                u61 = false;
                u62 = u32.CanvasPosition.Y;
            end;
        end);
    end;

    u32:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 322
        -- upvalues: u61 (ref), u22 (ref), u32 (copy), u62 (ref), Kit (copy), Chairs (ref), u15 (copy), u1 (ref)
        if u61 or not u22.IsOpen() then
            return;
        end;

        local Y = u32.CanvasPosition.Y;

        if u62 and math.abs(Y - u62) < 6 then
            return;
        end;

        u62 = nil;
        local math_max_ret = math.max(0, u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y);

        if math_max_ret <= 0 then
            return;
        end;

        local Y2 = u32.AbsoluteWindowSize.Y;
        local math_min_ret = math.min(Y2 * 0.5, math_max_ret);
        local math_max_ret2 = math.max(1, math_min_ret);
        local v86 = (Y + Y2 * (math.clamp((Y - (math_max_ret - math_max_ret2)) / math_max_ret2, 0, 1) * 0.7 + 0.3)) / math.max(Kit.Scale or 1, 0.01);
        local Id = Chairs.Sections[1].Id;

        for _, v in Chairs.Sections do
            if u15[v.Id].Y - 4 <= v86 then
                Id = v.Id;
            end;
        end;

        u1.MarkSection(Id);
    end);

    function u1.FirstOpen(p87, p88) -- Line: 348
        -- upvalues: State (copy), Chairs (ref)
        local v89 = State.Current and State.Current.Band;
        local v90 = State.SavedSeats() or (v89 and (v89.Roster or {}) or {});
        local v91 = v89 and v89.Next or {};
        local v92 = nil;

        for _, v in Chairs.List do
            if v.Section == p87 and (v90[v.Id] == nil and v91[v.Id] == nil) then
                if v.Id == p88 then
                    return p88;
                end;

                v92 = v92 or v.Id;
            end;
        end;

        return v92;
    end;

    function u1.FirstIn(p93) -- Line: 363
        -- upvalues: Chairs (ref), u9 (ref)
        for _, v in Chairs.List do
            if v.Section == p93 then
                return v.Id;
            end;
        end;

        return u9;
    end;

    u17.outline = new("UIGradient", {
        Name = "SelectionSheen",
        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 128, 86)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)) })
    });
    Kit.pad(14, 14, 14, 14).Parent = u34;
    local u94 = Kit.scroll({
        Name = "DetailScroll",
        Kind = "List",
        Size = UDim2.new(1, 0, 1, -104),
        Parent = u34
    });
    u94.ZIndex = 8;
    Kit.list(Enum.FillDirection.Vertical, 10).Parent = u94;
    Kit.pad(3, 0, 3, 3).Parent = u94;
    local u95 = new("Frame", {
        Name = "BigPreview",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 8,
        Size = UDim2.new(1, -8, 0, 110),
        Parent = u94
    });
    u17.big = Kit.instrumentPreview(Chairs.ById[u9].Default, u95, 9);
    local u96 = Kit.text({
        Text = "",
        Font = "Display",
        Size = 24,
        Color = "Accent",
        Order = 2,
        Z = 8,
        Dim = UDim2.new(1, -8, 0, 30),
        Parent = u94
    });
    Kit.scaleDown(u96, 16);
    local u97 = Kit.text({
        Text = "",
        Size = 15,
        Color = "TextDim",
        Order = 3,
        Z = 8,
        Dim = UDim2.new(1, -8, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u94
    });
    local u98 = {};
    local u99 = {};

    for i, v in Config.Difficulties do
        local v103 = Kit.button({
            Style = "Ghost",
            TextSize = 17,
            Z = 9,
            Name = v.Id,
            Text = v.Name,
            Order = i,
            Parent = u30.Grid,

            OnClick = function() -- Line: 399, Name: OnClick
                -- upvalues: DiffLock (ref), v (copy), u7 (copy), u12 (ref), u8 (copy), u1 (ref), State (copy)
                local v100 = DiffLock.Message(v.Id);

                if v100 then
                    u7.Toast(v100, "Error");

                    return;
                end;

                if u12 ~= v.Id then
                    u12 = v.Id;
                    u8.Settings:Set({
                        Difficulty = v.Id
                    });
                end;

                u1.RefreshDifficulty();
                local v101 = State.MyState();

                if v101 ~= "Audience" and v101 ~= "Practice" then
                    local v102 = u8.Actions.Call("SetDifficulty", {
                        difficulty = v.Id
                    });

                    if not v102.ok and v102.err then
                        u7.Toast(v102.err, "Error");
                    end;
                end;
            end
        });
        v103.Label.Size = UDim2.new(1, -24, 1, 0);
        v103.Label.Position = UDim2.fromOffset(18, 0);
        Kit.scaleDown(v103.Label, 12);
        new("Frame", {
            Name = "Dot",
            BorderSizePixel = 0,
            Rotation = 45,
            ZIndex = 11,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 9, 0.5, 0),
            Size = UDim2.fromOffset(8, 8),
            BackgroundColor3 = v.Color,
            Parent = v103
        });

        if FireWord.Burns(v.Id) then
            FireWord.AttachLabel(v103.Label, {
                Button = v103
            });
        end;

        u99[v.Id] = v103;
        u98[v.Id] = DiffLock.Dress(v103, v.Id);
    end;

    u17.soloModes = {};

    local function soloModeFor(p104) -- Line: 434
        -- upvalues: u17 (copy), State (copy), u8 (copy)
        if u17.soloModes[p104] ~= nil then
            return u17.soloModes[p104] or nil;
        end;

        local v105 = State.Profile and State.Profile.Settings;
        local v106 = v105 and v105.SoloModes or u8.Settings.Get().SoloModes;

        return type(v106) == "table" and v106[p104] or nil;
    end;

    local v108, u109, v110 = Kit.segmented({
        Name = "Solos",
        Label = "Your solos",
        Value = "Written",
        Options = { {
                Id = "Written",
                Text = "Written"
            }, {
                Id = "Improv",
                Text = "Improvised"
            }, {
                Id = "None",
                Text = "None"
            } },

        OnChanged = function(p107) -- Line: 444, Name: OnChanged
            -- upvalues: u17 (copy)
            u17.pickSolo(p107);
        end
    });

    function u17.pickSolo(p111) -- Line: 447
        -- upvalues: State (copy), u1 (ref), u17 (copy), u8 (copy)
        if p111 == "Improv" and not State.HasPass("ImprovPass") then
            u1.RefreshSolo();
            u17.lock.Press(function() -- Line: 450
                -- upvalues: u17 (ref)
                u17.pickSolo("Improv");
            end);

            return;
        end;

        u17.lock.Forget();
        local soloInst = u17.soloInst;

        if soloInst then
            local v112;

            if u17.soloModes[soloInst] == nil then
                local v113 = State.Profile and State.Profile.Settings;
                local v114 = v113 and v113.SoloModes or u8.Settings.Get().SoloModes;

                if type(v114) == "table" then
                    v112 = v114[soloInst] or nil;
                else
                    v112 = nil;
                end;
            else
                v112 = u17.soloModes[soloInst] or nil;
            end;

            if v112 then
                local v115 = u8.Actions.Call("SoloMode", {
                    mode = "Default",
                    instrument = soloInst
                });

                if v115 and v115.ok then
                    u17.soloModes[soloInst] = false;
                end;
            end;
        end;

        u8.Settings:Set(p111 == "None" and {
            WantSolos = false
        } or {
            WantSolos = true,
            PreferImprov = p111 == "Improv"
        });
        u1.RefreshSolo();
    end;

    v108.Row.Size = UDim2.new(1, 0, 0, 56);
    v108.Size = UDim2.new(1, -8, 0, 88);
    v108.LayoutOrder = 4;
    v108.Parent = u94;

    for _, v in v110 do
        local Label = v.Label;
        local Label2 = v.Label;
        local UDim2_new_ret = UDim2.new(1, -8, 1, 0);
        local UDim2_fromOffset_ret = UDim2.fromOffset(4, 0);
        Label.Size = UDim2_new_ret;
        Label2.Position = UDim2_fromOffset_ret;
        Kit.scaleDown(v.Label, 12);
    end;

    u17.lock = ImprovLock.New(u7, u8, v110.Improv);
    u17.soloInfo = Kit.text({
        Text = "",
        Size = 14,
        Color = "TextDim",
        Order = 5,
        Z = 8,
        Dim = UDim2.new(1, -8, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u94
    });
    new("Frame", {
        Name = "EndSpacer",
        BackgroundTransparency = 1,
        LayoutOrder = 6,
        Size = UDim2.new(1, 0, 0, 2),
        Parent = u94
    });
    local u116 = new("Frame", {
        Name = "Footer",
        BackgroundTransparency = 1,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, 96),
        Parent = u34
    });
    local u117 = new("Frame", {
        Name = "Actions",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 56),
        Parent = u116
    }, { Kit.list(Enum.FillDirection.Horizontal, 8) });
    local u118 = Kit.text({
        Text = "",
        Size = 14,
        Color = "TextDim",
        Z = 8,
        Truncate = true,
        Dim = UDim2.new(1, 0, 0, 36),
        Pos = UDim2.fromOffset(0, 60),
        Y = Enum.TextYAlignment.Top,
        Parent = u116
    });

    local function call(p119, p120, p121) -- Line: 487
        -- upvalues: u8 (copy), Kit (copy), u7 (copy)
        local v122 = u8.Actions.Call(p119, p120);

        if v122.ok then
            Kit.sound(p119 == "Reserve" and "Reserve" or "Confirm");

            if p121 then
                u7.Toast(p121, "Success");

                return v122;
            end;
        elseif v122.err then
            u7.Toast(v122.err, "Error");
        end;

        return v122;
    end;

    local u123 = Kit.button({
        Name = "Primary",
        Text = "Join now",
        Style = "Gold",
        Order = 1,
        TextSize = 18,
        Z = 9,
        Sound = false,
        Size = UDim2.new(1, 0, 1, 0),
        Parent = u117
    });
    local u124 = {};
    u123.Activated:Connect(function() -- Line: 502
        -- upvalues: u123 (copy), u124 (ref)
        if u123:GetAttribute("Disabled") ~= true and u124.Primary then
            u124.Primary();
        end;
    end);

    function u1.RefreshDifficulty() -- Line: 508
        -- upvalues: Timing (ref), u12 (ref), u99 (copy), Kit (copy), u98 (copy), u17 (copy)
        local v125 = Timing.Difficulty(u12);

        for i, v in u99 do
            Kit.setStyle(v, i == v125.Id and "Gold" or "Ghost");
            u98[i]();
        end;

        u17.diffBlurb.Text = v125.Blurb or "";
    end;

    function u1.RefreshSolo() -- Line: 517
        -- upvalues: u8 (copy), State (copy), u20 (ref), u11 (ref), Kit (copy), u7 (copy), Chairs (ref), u9 (ref), u17 (copy), u109 (copy)
        local v126 = u8.Settings.Get();
        local v127 = State.HasPass("ImprovPass");

        if v127 and (u20 and u11) then
            u20 = false;
            Kit.sound("LevelUp");
            u7.Toast("Improvised solos unlocked for good. Switch between written and improvised any time.", "Success");
        end;

        local v128 = Chairs.ById[u9];
        local Current = State.Current;
        local v129;

        if v128 then
            if Current then
                Current = Current.Session;
            end;

            local v130;

            if Current and (Current.Variants and Current.Variants[v128.Id]) then
                v130 = Current.Variants[v128.Id];
            else
                v130 = v128.Default;
            end;

            v129 = v130 or nil;
        else
            v129 = nil;
        end;

        u17.soloInst = v129;
        local v131;

        if u17.soloInst then
            local soloInst = u17.soloInst;
            local v132;

            if u17.soloModes[soloInst] == nil then
                local v133 = State.Profile and State.Profile.Settings;
                local v134 = v133 and v133.SoloModes or u8.Settings.Get().SoloModes;
                v132 = type(v134) == "table" and v134[soloInst] or nil;
            else
                v132 = u17.soloModes[soloInst] or nil;
            end;

            v131 = v132 or nil;
        else
            v131 = nil;
        end;

        local v135 = v126.WantSolos == false and "None" or (v131 == "Improv" and v127 and "Improv" or (v131 == "Written" and "Written" or (v126.PreferImprov == true and v127 and "Improv" or "Written")));
        u109(v135);
        u17.lock.Refresh();
        local v136 = v135 == "None" and "You play your part and no solos." or (v135 == "Improv" and "You make your solos up on eight keys." or "Your solos are written for you, on four lanes.");

        if (State.Profile and (State.Profile.Entitlements and State.Profile.Entitlements.GuaranteedSolo) or 0) > 0 then
            v136 = v136 .. " Your Guaranteed Solo plays in the next song you join.";
        end;

        u17.soloInfo.Text = v136;
    end;

    local u137 = nil;

    local function refreshDetails() -- Line: 543
        -- upvalues: State (copy), Chairs (ref), u9 (ref), u17 (copy), u11 (ref), u96 (copy), u97 (copy), u137 (ref), u1 (ref)
        local Current = State.Current;

        if Current then
            Current = Current.Session;
        end;

        local v138 = Chairs.ById[u9];

        if not v138 then
            return;
        end;

        local v139;

        if Current and (Current.Variants and Current.Variants[v138.Id]) then
            v139 = Current.Variants[v138.Id];
        else
            v139 = v138.Default;
        end;

        u17.big:SetInstrument(v139);
        u17.big:SetLive(u11, true);
        u96.Text = v138.Short;
        u97.Text = v138.Role or "";
        u137();
        u1.RefreshDifficulty();
        u1.RefreshSolo();
    end;

    u137 = function() -- Line: 561, Name: refreshAction
        -- upvalues: State (copy), Chairs (ref), u9 (ref), LocalUserId (copy), u124 (ref), Kit (copy), u123 (copy), u12 (ref), u8 (copy), u7 (copy), u118 (copy), u22 (ref)
        local Current = State.Current;
        local u140 = Chairs.ById[u9];

        if not u140 then
            return;
        end;

        local v141 = State.SavedSeats();
        local v142 = v141 or (Current and (Current.Band.Roster or {}) or {});
        local v143 = v141 and {} or (Current and Current.Band.Next or {});
        local v144 = v142[u9];
        local v145 = v143[u9];
        local v146 = LocalUserId();
        local v147 = State.MyState();
        local v148 = State.MySavedChair();
        local v149;

        if v141 then
            v149 = v148;
        else
            v149 = State.MyChair();
        end;

        if v144 and (v144.UserId ~= v146 and v144) then
            v145 = v144;
        elseif not (v145 and (v145.UserId ~= v146 and v145)) then
            v145 = nil;
        end;

        u124 = {};
        Kit.setEnabled(u123, true);
        Kit.setStyle(u123, "Gold");

        if u9 == v149 then
            if v147 == "Returning" then
                Kit.setButtonText(u123, "Stay in this chair");

                function u124.Primary() -- Line: 583
                    -- upvalues: u9 (ref), u12 (ref), u8 (ref), Kit (ref), u7 (ref)
                    local v150 = u8.Actions.Call("Reserve", {
                        chair = u9,
                        difficulty = u12
                    });

                    if not v150.ok then
                        if v150.err then
                            u7.Toast(v150.err, "Error");
                        end;

                        return;
                    end;

                    Kit.sound("Reserve");
                    u7.Toast("You\'re staying for the next song.", "Success");
                end;

                u118.Text = "You leave the stage after this song.";

                return;
            end;

            Kit.setButtonText(u123, "Your chair");
            Kit.setEnabled(u123, false);
            u118.Text = "Pick another chair to switch to it.";

            return;
        end;

        if v145 then
            Kit.setButtonText(u123, "Taken");
            Kit.setEnabled(u123, false);
            u118.Text = tostring(v145.Name or "Another player") .. " is in this chair. Pick an open one.";

            return;
        end;

        if v149 then
            local v151;

            if v148 then
                v151 = nil;
            else
                v151 = Chairs.SwitchRefusal(State.Phase());
            end;

            if v151 then
                Kit.setButtonText(u123, "Switch between songs");
                Kit.setEnabled(u123, false);
                u118.Text = v151;

                return;
            end;

            Kit.setButtonText(u123, "Switch to this chair");

            function u124.Primary() -- Line: 600
                -- upvalues: u9 (ref), u12 (ref), u140 (copy), u8 (ref), Kit (ref), u7 (ref), u22 (ref)
                local v152 = {
                    chair = u9,
                    difficulty = u12
                };
                local v153 = "Switched to " .. u140.Short .. ".";
                local v154 = u8.Actions.Call("Reserve", v152);

                if v154.ok then
                    Kit.sound("Reserve");

                    if v153 then
                        u7.Toast(v153, "Success");
                    end;
                elseif v154.err then
                    u7.Toast(v154.err, "Error");
                end;

                if v154.ok and u22.IsOpen() then
                    u22.Close();
                end;
            end;

            u118.Text = v148 and "You play here after the encore." or "You move to this chair now.";

            return;
        end;

        local v155, v156 = State.CanJoinNow(u9);

        if v155 then
            Kit.setButtonText(u123, "Join now");

            function u124.Primary() -- Line: 616
                -- upvalues: u9 (ref), u12 (ref), u8 (ref), Kit (ref), u7 (ref), u140 (copy)
                local v157 = u8.Actions.Call("Reserve", {
                    chair = u9,
                    difficulty = u12
                });

                if v157.ok then
                    Kit.sound("Reserve");
                elseif v157.err then
                    u7.Toast(v157.err, "Error");
                end;

                if v157.ok then
                    local v158 = type(v157.data) == "table" and v157.data or {};
                    local v159;

                    if v158.FromT == nil then
                        v159 = "You\'re in on " .. u140.Short .. "!";
                    else
                        v159 = "You\'re in! Your " .. u140.Short .. " part starts at the next bar.";
                    end;

                    u7.Toast(v159, "Success");
                end;
            end;

            u118.Text = v156 and "Your part starts at the next bar." or "You play the next song.";

            return;
        end;

        if State.EncoreOn() then
            Kit.setButtonText(u123, "After the encore");
            Kit.setEnabled(u123, false);
            u118.Text = "You can join after the encore.";

            return;
        end;

        Kit.setButtonText(u123, "Opens in a moment");
        Kit.setEnabled(u123, false);
        u118.Text = "You can join this chair in a few seconds.";
    end;

    local function refreshCards() -- Line: 636
        -- upvalues: State (copy), LocalUserId (copy), u11 (ref), Kit (copy), u17 (copy), u14 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret3 (ref), u9 (ref), Color3_fromRGB_ret2 (ref)
        local Current = State.Current;

        if Current then
            local _ = Current.Session;
        end;

        local v160 = State.SavedSeats();
        local v161 = v160 or (Current and (Current.Band.Roster or {}) or {});
        local v162 = v160 and {} or (Current and Current.Band.Next or {});
        local v163 = LocalUserId();
        local v164 = u11 and not Kit.Reduced();
        u17.outline.Parent = nil;

        for i, v in u14 do
            local v165 = v161[i];
            local v166;

            if v165 == nil then
                v166 = false;
            else
                v166 = v165.UserId == v163;
            end;

            local v167 = v165 or v162[i];
            local v168;

            if v167 == nil then
                v168 = false;
            else
                v168 = v167.UserId == v163;
            end;

            local Now = v.Now;
            local v169;

            if v168 then
                v169 = v166 and (v165.LeaveAfter and "You · leaving" or "You\'re here") or "You";
            else
                v169 = not v167 and "Open" or tostring(v167.Name or "Player");
            end;

            Now.Text = v169;
            local v170;

            if v167 == nil then
                v170 = false;
            else
                v170 = not v168;
            end;

            if v.Taken ~= v170 then
                v.Taken = v170;
                Kit.paint(v.Card, "BackgroundColor3", not v170 and "PanelLift" or Color3_fromRGB_ret);
                v.Portrait.BackgroundTransparency = v170 and 0.5 or 0;
                v.Portrait.Image.ImageTransparency = v170 and 0.45 or 0;
                local Image = v.Portrait.Image;
                local v171;

                if v170 then
                    v171 = Color3.fromRGB(190, 190, 190);
                else
                    v171 = Color3.new(1, 1, 1);
                end;

                Image.ImageColor3 = v171;
            end;

            Kit.paint(v.Now, "TextColor3", v168 and "AccentBright" or (not v170 and "Success" or Color3_fromRGB_ret3));
            local v172;

            if v167 then
                v172 = v167.UserId;
            else
                v172 = v167;
            end;

            Kit.setPortrait(v.Portrait, v172);
            v.Portrait.Visible = v167 ~= nil;
            Kit.paint(v.Name, "TextColor3", not v170 and "Text" or Color3_fromRGB_ret3);
            local v173 = i == u9;

            if v.Stroke then
                Kit.paint(v.Stroke, "Color", v173 and "AccentBright" or (not v170 and "Success" or Color3_fromRGB_ret2));
                v.Stroke.Thickness = v173 and 3 or 1.5;
                v.Stroke.Transparency = v173 and 0 or (v170 and 0.2 or (v167 and 0.5 or 0.35));

                if v173 and v164 then
                    u17.outline.Parent = v.Stroke;
                end;
            end;
        end;
    end;

    function u1.Refresh(p174) -- Line: 678
        -- upvalues: refreshCards (copy), refreshDetails (copy), Chairs (ref), u14 (copy), Kit (copy), Theme (copy)
        refreshCards();
        refreshDetails();

        if p174 then
            local v175 = 0;

            for _, v in Chairs.List do
                if p174 == true or v.Section == p174 then
                    local u176 = u14[v.Id];
                    v175 = v175 + 1;
                    u176.Tilt.Scale = 0.9;
                    task.delay(v175 * 0.02, function() -- Line: 688
                        -- upvalues: Kit (ref), u176 (copy), Theme (ref)
                        Kit.tween(u176.Tilt, Theme.Motion.Open, {
                            Scale = 1
                        }, Theme.Motion.EaseBack);
                    end);
                end;
            end;
        end;
    end;

    function u1.Wake() -- Line: 697
        -- upvalues: u11 (ref), State (copy), refreshCards (copy), refreshDetails (copy), u22 (ref), u16 (copy), u17 (copy), u137 (ref), u1 (ref), u8 (copy), u12 (ref), Kit (copy), TweenService (ref)
        if u11 then
            return;
        end;

        u11 = true;

        local function inBand() -- Line: 704
            -- upvalues: State (ref)
            return (State.MyChair() ~= nil or State.MyNext() ~= nil) and true or State.MySavedChair() ~= nil;
        end;

        local u177 = (State.MyChair() ~= nil or State.MyNext() ~= nil) and true or State.MySavedChair() ~= nil;

        local function both() -- Line: 708
            -- upvalues: refreshCards (ref), refreshDetails (ref), State (ref), u177 (ref), u22 (ref)
            refreshCards();
            refreshDetails();
            local v178 = (State.MyChair() ~= nil or State.MyNext() ~= nil) and true or State.MySavedChair() ~= nil;

            if v178 and not u177 then
                task.defer(function() -- Line: 713
                    -- upvalues: u22 (ref)
                    if u22.IsOpen() then
                        u22.Close();
                    end;
                end);
            end;

            u177 = v178;
        end;

        table.insert(u16, State.Changed:Connect(both));
        local u179 = {};
        u17.tick = u179;
        task.spawn(function() -- Line: 725
            -- upvalues: u11 (ref), u17 (ref), u179 (copy), u137 (ref)
            while u11 and u17.tick == u179 do
                task.wait(1);

                if u11 and u17.tick == u179 then
                    local success, result = pcall(u137);

                    if not success then
                        warn("[JBS] band menu:", result);
                        task.wait(5);
                    end;
                end;
            end;
        end);
        table.insert(u16, State.ProfileChanged:Connect(both));
        table.insert(u16, State.PassesChanged:Connect(function() -- Line: 738
            -- upvalues: u1 (ref)
            u1.RefreshSolo();
        end));
        table.insert(u16, u8.Settings.Changed:Connect(function(p180, p181) -- Line: 741
            -- upvalues: u12 (ref), u1 (ref)
            if p181.Difficulty and (p180.Difficulty and p180.Difficulty ~= u12) then
                u12 = p180.Difficulty;
                u1.RefreshDifficulty();
            end;

            if p181.WantSolos or p181.PreferImprov then
                u1.RefreshSolo();
            end;
        end));

        if not Kit.Reduced() then
            u17.outline.Rotation = 0;
            u17.outlineTween = TweenService:Create(u17.outline, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
                Rotation = 360
            });
            u17.outlineTween:Play();
        end;
    end;

    function u1.Sleep() -- Line: 758
        -- upvalues: u11 (ref), u17 (copy), u16 (copy), u10 (ref)
        u11 = false;
        u17.tick = nil;

        for _, v in u16 do
            v:Disconnect();
        end;

        table.clear(u16);

        if u17.outlineTween then
            u17.outlineTween:Cancel();
            u17.outlineTween = nil;
        end;

        u17.outline.Parent = nil;
        u10 = nil;
        u17.big:Release();
    end;

    local function shown(p182) -- Line: 779
        if not (p182 and (p182.Parent and (p182.AbsoluteSize.X > 2 and p182.AbsoluteSize.Y > 2))) then
            return false;
        end;

        local v183 = p182;

        while p182 and p182:IsA("GuiObject") do
            if not p182.Visible then
                return false;
            end;

            p182 = p182.Parent;
        end;

        local v184 = v183:FindFirstAncestorOfClass("ScrollingFrame");

        if v184 then
            local v185 = v183.AbsolutePosition + v183.AbsoluteSize / 2;
            local AbsolutePosition = v184.AbsolutePosition;
            local v186 = v184.AbsolutePosition + v184.AbsoluteSize;

            if v185.X < AbsolutePosition.X or (v185.X > v186.X or (v185.Y < AbsolutePosition.Y or v185.Y > v186.Y)) then
                return false;
            end;
        end;

        return true;
    end;

    function u1.CoachTarget() -- Line: 801
        -- upvalues: u22 (ref), State (copy), u13 (ref), u9 (ref), u124 (ref), u123 (copy), shown (copy), u17 (copy), Kit (copy), u34 (copy), Chairs (ref), u32 (copy)
        if not u22.IsOpen() then
            return nil;
        end;

        local v187 = State.Current and State.Current.Band;
        local v188 = v187 and (v187.Next or {}) or {};
        local v189 = v187 and v187.Roster or {};

        if u13 and (v188[u9] == nil and (v189[u9] == nil and (u124.Primary and (u123:GetAttribute("Disabled") ~= true and shown(u123))))) then
            return u123, "Reserve";
        end;

        if (u17.roomLeft or 0) >= 60 and not (Kit.Compact and u34.Visible) then
            for _, v in Chairs.List do
                if v188[v.Id] == nil and v189[v.Id] == nil then
                    return u32, "Chair";
                end;
            end;
        end;

        return nil;
    end;

    function u1.Select(p190, p191) -- Line: 825
        -- upvalues: Chairs (ref), u9 (ref), u1 (ref), u60 (ref), u63 (ref), u61 (ref), u62 (ref), u32 (copy), refreshCards (copy), refreshDetails (copy), u124 (ref), u123 (copy), Kit (copy), Theme (copy)
        if not Chairs.ById[p190] then
            return;
        end;

        u9 = p190;

        if p191 then
            u1.MarkSection(Chairs.ById[p190].Section);
            u60 = u60 + 1;

            if u63 then
                u63:Cancel();
                u63 = nil;
            end;

            u61 = false;
            u62 = u32.CanvasPosition.Y;
        else
            u1.ShowChair(p190);
        end;

        refreshCards();
        refreshDetails();

        if p191 and (u124.Primary and (u123:GetAttribute("Disabled") ~= true and not Kit.Reduced())) then
            local PressScale = u123.PressScale;
            PressScale.Scale = 1.06;
            Kit.tween(PressScale, Theme.Motion.Medium, {
                Scale = 1
            }, Theme.Motion.EaseBack);
        end;

        if Kit.Compact then
            u1.ShowSheet(true);
        end;
    end;

    local u192 = false;
    local u193 = 0.32;
    local u194 = Kit.iconButton({
        Name = "CloseSheet",
        Text = "Close",
        Z = 12,
        Size = UDim2.fromOffset(110, 48),
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, -6, 0, 6),
        Parent = u34
    });
    u194.Visible = false;
    u194.Activated:Connect(function() -- Line: 856
        -- upvalues: u1 (ref)
        u1.ShowSheet(false);
    end);

    function u1.ShowSheet(p195) -- Line: 859
        -- upvalues: Kit (copy), u192 (ref), u194 (copy), u34 (copy), Theme (copy), u193 (ref)
        if not Kit.Compact then
            return;
        end;

        u192 = p195;
        u194.Visible = true;

        if not p195 then
            Kit.tween(u34, Theme.Motion.Short, {
                Position = UDim2.new(0, 0, 1.05, 0)
            });
            task.delay(0.25, function() -- Line: 871
                -- upvalues: u192 (ref), Kit (ref), u34 (ref)
                if not u192 and Kit.Compact then
                    u34.Visible = false;
                end;
            end);

            return;
        end;

        u34.Visible = true;
        u34.Position = UDim2.new(0, 0, 1.05, 0);
        Kit.tween(u34, Theme.Motion.Open, {
            Position = UDim2.new(0, 0, u193, 0)
        });
    end;

    local u196 = 0;
    local u197 = 0;
    local u198 = 0;
    local u199 = 0;

    local function sizeScroll() -- Line: 887
        -- upvalues: u198 (ref), u94 (copy), u118 (copy), u197 (ref), u196 (ref)
        if u198 > 0 then
            u94.Size = UDim2.new(1, -(u198 + 10), 1, 0);
            u118.Visible = u197 == 0;

            return;
        end;

        u94.Size = UDim2.new(1, 0, 1, -104 - u196 - math.max(0, u197 - 8));
        u118.Visible = true;
    end;

    local function bodyBase() -- Line: 897
        -- upvalues: Body (copy)
        local v200 = Body;
        local v201 = 1;

        while v200 and not v200:IsA("LayerCollector") do
            local v202 = v200:FindFirstChildOfClass("UIScale");

            if v202 then
                v201 = v201 * v202.Scale;
            end;

            v200 = v200.Parent;
        end;

        return Body.AbsoluteSize / math.max(v201, 0.01);
    end;

    local function bodyBaseY() -- Line: 908
        -- upvalues: bodyBase (copy)
        return bodyBase().Y;
    end;

    local function layoutTop(u203) -- Line: 915
        -- upvalues: Kit (copy), bodyBase (copy), u30 (copy), Config (ref), u99 (copy), u17 (copy), u31 (copy), Chairs (ref), u24 (copy)
        local math_max_ret = math.max(40, Kit.MinTouch or 0);
        local v204 = bodyBase().Y >= 300;
        local u205 = v204 and 0 or 120;
        local u206 = not v204;

        local function place(p207, p208, p209) -- Line: 921
            -- upvalues: u203 (copy), u205 (ref), u206 (ref), math_max_ret (copy)
            local v210 = 128 + p208 * 88 + (p208 - 1) * 6;

            if v210 > u203 then
                local math_ceil_ret = math.ceil(p208 / 2);
                local v211 = math.ceil(p208 / math_ceil_ret) * (math_max_ret + 6) - 6;
                p207.Label.Position = UDim2.fromOffset(0, p209);
                p207.Label.Size = UDim2.new(1, 0, 0, 22);
                p207.Grid.Position = UDim2.fromOffset(0, p209 + 24);
                p207.Grid.Size = UDim2.new(1, 0, 0, v211);
                p207.Cells.CellSize = UDim2.fromOffset(math.floor((u203 - (math_ceil_ret - 1) * 6) / math_ceil_ret), math_max_ret);

                return p209 + 24 + v211, 0;
            end;

            if u203 - u205 < v210 then
                u205 = 0;
                u206 = false;
            end;

            local math_floor_ret = math.floor((u203 - u205 - 128 - (p208 - 1) * 6) / p208);
            local math_min_ret = math.min(132, math_floor_ret);
            p207.End = 128 + p208 * math_min_ret + (p208 - 1) * 6;
            p207.Label.Position = UDim2.fromOffset(0, p209);
            p207.Label.Size = UDim2.fromOffset(128, math_max_ret);
            p207.Grid.Position = UDim2.fromOffset(128, p209);
            p207.Grid.Size = UDim2.new(1, -128, 0, math_max_ret);
            p207.Cells.CellSize = UDim2.fromOffset(math_min_ret, math_max_ret);

            return p209 + math_max_ret, 128;
        end;

        local v212, v213 = place(u30, #Config.Difficulties, 0);
        local v214 = u30.Cells.CellSize.X.Offset < 118;

        for _, v in u99 do
            local Dot = v:FindFirstChild("Dot");

            if Dot then
                Dot.Visible = not v214;
            end;

            local Label = v.Label;
            local v215;

            if v214 then
                v215 = UDim2.new(1, -6, 1, 0);
            else
                v215 = UDim2.new(1, -24, 1, 0);
            end;

            Label.Size = v215;
            v.Label.Position = UDim2.fromOffset(v214 and 3 or 18, 0);
        end;

        u206 = u206 and v213 > 0;
        u17.diffBlurb.Visible = v204 or u206;

        if u206 then
            u17.diffBlurb.Position = UDim2.fromOffset(u30.End + 10, 0);
            u17.diffBlurb.Size = UDim2.new(1, -(u30.End + 10), 0, v212);
        else
            u17.diffBlurb.Position = UDim2.fromOffset(v213, v212 + 3);
            u17.diffBlurb.Size = UDim2.new(1, -v213, 0, 20);
        end;

        local v216 = place(u31, #Chairs.Sections, v212 + (v204 and 30 or 10));
        u24.Size = UDim2.new(0, u203, 0, v216);

        return v216 + 10;
    end;

    local u217 = nil;

    function u1.CoachRoom(p218, p219) -- Line: 973
        -- upvalues: u197 (ref), sizeScroll (copy), u199 (ref), u217 (ref)
        local math_floor_ret = math.floor(p218 or 0);
        local math_max_ret = math.max(0, math_floor_ret);
        local math_floor_ret2 = math.floor(p219 or 0);
        local math_max_ret2 = math.max(0, math_floor_ret2);

        if math_max_ret ~= u197 then
            u197 = math_max_ret;
            sizeScroll();
        end;

        if math_max_ret2 ~= u199 then
            u199 = math_max_ret2;
            u217();
        end;
    end;

    u217 = function() -- Line: 984, Name: layout
        -- upvalues: Body (copy), Kit (copy), layoutTop (copy), bodyBase (copy), u17 (copy), u199 (ref), u198 (ref), u95 (copy), u116 (copy), u117 (copy), u118 (copy), u193 (ref), u32 (copy), u34 (copy), u192 (ref), u194 (copy), u196 (ref), u94 (copy), sizeScroll (copy), u96 (copy), Chairs (ref), u15 (copy), u14 (copy)
        local v220 = Body.AbsoluteSize.X / math.max(0.01, Kit.Scale);
        local v221;

        if Kit.Compact then
            v221 = bodyBase().X;
        else
            local v222 = bodyBase().X * 0.63;
            v221 = math.floor(v222) - 10;
        end;

        local v223 = layoutTop(v221);
        local math_max_ret = math.max(Kit.Compact and 62 or 84, Kit.MinTouch or 0);
        local v224 = Kit.Compact and 26 or 34;
        u17.roomLeft = bodyBase().Y - v223 - v224 - math_max_ret - 16;

        if u199 <= u17.roomLeft then
            v223 = v223 + u199;
        end;

        local v225 = math.max(48, Kit.MinTouch or 0) + 6 + 6;
        local v226 = Kit.Compact and 0.68 * bodyBase().Y - 28 - 104 - v225 < 120;
        local v227;

        if v226 then
            local math_floor_ret = math.floor(v220 * 0.36);
            v227 = math.clamp(math_floor_ret, 200, 260);
        else
            v227 = 0;
        end;

        u198 = v227;
        u95.Visible = not v226;
        u95.Size = UDim2.new(1, -8, 0, Kit.Compact and 84 or 110);

        if v226 then
            u116.AnchorPoint = Vector2.new(1, 1);
            u116.Position = UDim2.fromScale(1, 1);
            u116.Size = UDim2.new(0, u198, 1, -v225);
            u117.AnchorPoint = Vector2.new(0, 1);
            u117.Position = UDim2.fromScale(0, 1);
            u118.Position = UDim2.new();
            u118.Size = UDim2.new(1, 0, 1, -64);
        else
            u116.AnchorPoint = Vector2.new(0, 1);
            u116.Position = UDim2.fromScale(0, 1);
            u116.Size = UDim2.new(1, 0, 0, 96);
            u117.AnchorPoint = Vector2.zero;
            u117.Position = UDim2.new();
            u118.Position = UDim2.fromOffset(0, 60);
            u118.Size = UDim2.new(1, 0, 0, 36);
        end;

        if Kit.Compact then
            local v228;

            if v226 then
                v228 = 0;
            else
                local Y = bodyBase().Y;
                local v229 = 1 - 560 / math.max(Y, 1);
                v228 = math.clamp(v229, 0, 0.32);
            end;

            u193 = v228;
            u32.Position = UDim2.fromOffset(0, v223);
            u32.Size = UDim2.new(1, 0, 1, -v223);
            u34.Size = UDim2.new(1, 0, 1 - u193, 0);
            local v230;

            if u192 then
                v230 = UDim2.new(0, 0, u193, 0);
            else
                v230 = UDim2.new(0, 0, 1.05, 0);
            end;

            u34.Position = v230;
            u34.ZIndex = 20;
            u34.Visible = u192;
            u194.Visible = true;

            if v226 then
                u196 = 0;
                u94.Position = UDim2.new();
                sizeScroll();
                u96.Parent = u94;
                u96.Position = UDim2.new();
                u96.Size = UDim2.new(1, -8, 0, 30);
            else
                u196 = v225;
                u94.Position = UDim2.fromOffset(0, v225);
                sizeScroll();
                u96.Parent = u34;
                u96.Position = UDim2.fromOffset(0, 3);
                u96.Size = UDim2.new(1, -126, 0, v225 - 6);
            end;
        else
            u34.Visible = true;
            u32.Position = UDim2.fromOffset(0, v223);
            u32.Size = UDim2.new(0.63, -10, 1, -v223);
            u34.Size = UDim2.new(0.37, 0, 1, 0);
            u34.Position = UDim2.new(0.63, 0, 0, 0);
            u194.Visible = false;
            u196 = 0;
            u94.Position = UDim2.new();
            sizeScroll();
            u96.Parent = u94;
            u96.Position = UDim2.new();
            u96.Size = UDim2.new(1, -8, 0, 30);
        end;

        if not Kit.Compact then
            v220 = v220 * 0.63 - 10;
        end;

        local v231 = v220 - 24;
        local math_floor_ret = math.floor((v231 + 12) / ((Kit.Compact and 150 or 180) + 12));
        local math_max_ret2 = math.max(2, math_floor_ret);
        local math_floor_ret2 = math.floor((v231 - (math_max_ret2 - 1) * 12) / math_max_ret2);
        local math_clamp_ret = math.clamp(math_floor_ret2, 120, 260);
        local v232 = 4;

        for _, v in Chairs.Sections do
            local v233 = u15[v.Id];
            local math_ceil_ret = math.ceil(v233.Count / math_max_ret2);
            local v234 = math_ceil_ret * math_max_ret + (math_ceil_ret - 1) * 12;
            v233.Layout.FillDirectionMaxCells = math_max_ret2;
            v233.Layout.CellSize = UDim2.fromOffset(math_clamp_ret, math_max_ret);
            v233.Header.Size = UDim2.new(1, 0, 0, v224);
            v233.Grid.Position = UDim2.fromOffset(0, v224);
            v233.Grid.Size = UDim2.new(1, 0, 0, v234);
            v233.Group.Size = UDim2.new(1, 0, 0, v224 + v234);
            v233.Y = v232;
            v233.HeadH = v224;
            v233.CellH = math_max_ret;
            v233.Cols = math_max_ret2;
            v232 = v232 + (v224 + v234 + 14);
        end;

        local v235 = Kit.Compact and 19 or 24;

        for _, v in u14 do
            if v.Name:GetAttribute("DesignTextSize") ~= v235 then
                Kit.minText(v.Name, v235);
                v.Name.Size = UDim2.new(1, -16, 0, (math.ceil(v235 * 1.25)));
            end;

            v.NowMax.MaxSize = Vector2.new(math.max(60, math_clamp_ret - 16 - 25), 40);
        end;
    end;

    Body:GetPropertyChangedSignal("AbsoluteSize"):Connect(u217);
    Kit.Resized:Connect(u217);
    u217();
    u1.MarkSection(Section);
    u1.Window = u22;
    u1.Refresh(false);
end;

return u1;