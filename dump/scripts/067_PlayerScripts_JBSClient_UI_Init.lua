-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local ContextActionService = game:GetService("ContextActionService");
game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local Kit = require(script.Parent.Kit);
local PadListen = require(script.Parent.PadListen);
local Festive = require(script.Parent.Festive);
local Theme = Kit.Theme;
local new = Kit.new;
local u1 = {
    Kit = Kit,
    Windows = {},
    Stack = {},
    Playing = false,
    ScreenModules = { "TopBar", "Toasts", "BandMenu", "Voting", "EncoreShow", "Results", "Shop", "Encore", "Duet", "Gift", "Wardrobe", "Settings", "Profile", "Audience", "World", "Practice", "Boards", "HallOfRecords", "Coach", "AutoSeat", "Welcome", "NameTags", "SongsLoading", "Awards", "Popups", "SoloBuy", "PrivateQueue" },
    Screens = {}
};
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;

local function computeScale(p8) -- Line: 46
    local math_min_ret = math.min(p8.X / 1280, p8.Y / 720);

    return math.clamp(math_min_ret, 0.8, 1.5);
end;

local function viewport() -- Line: 51
    -- upvalues: u1 (copy)
    local Gui = u1.Gui;

    if Gui and Gui.AbsoluteSize.X > 0 then
        return Gui.AbsoluteSize;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    return workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1280, 720);
end;

local function topbarReserve(p9) -- Line: 64
    -- upvalues: u1 (copy), GuiService (copy)
    local Gui = u1.Gui;
    local TopbarInset = GuiService.TopbarInset;

    if not (Gui and (TopbarInset.Height > 0 and Gui.AbsoluteSize.X > 0)) then
        return 0, 0, 0;
    end;

    local AbsolutePosition = Gui.AbsolutePosition;
    local AbsoluteSize = Gui.AbsoluteSize;
    local GuiInset = GuiService:GetGuiInset();
    local v10 = TopbarInset.Max.Y - (AbsolutePosition.Y + GuiInset.Y);

    if v10 <= 0 then
        return 0, 0, 0;
    end;

    local math_max_ret = math.max(0, TopbarInset.Min.X - AbsolutePosition.X);
    local math_max_ret2 = math.max(0, AbsolutePosition.X + AbsoluteSize.X - TopbarInset.Max.X);

    return math_max_ret / p9, math_max_ret2 / p9, v10 / p9;
end;

local u11 = nil;
local u13 = Kit.relayouter(function() -- Line: 85
    -- upvalues: Kit (copy), u3 (ref)
    Kit.applyMinimums(u3);
end, function(p12) -- Line: 87
    -- upvalues: Kit (copy)
    Kit.Resized:Fire(Kit.Base.X, Kit.Base.Y, Kit.Compact, p12);
end, function() -- Line: 89
    -- upvalues: u11 (ref)
    u11();
end);

local function relayout() -- Line: 93
    -- upvalues: u1 (copy), Kit (copy), u3 (ref), u5 (ref), GuiService (copy), u6 (ref), topbarReserve (copy), UserInputService (copy), u13 (copy)
    local Gui = u1.Gui;
    local v14;

    if Gui and Gui.AbsoluteSize.X > 0 then
        v14 = Gui.AbsoluteSize;
    else
        local workspace_CurrentCamera = workspace.CurrentCamera;
        v14 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1280, 720);
    end;

    local math_min_ret = math.min(v14.X / 1280, v14.Y / 720);
    local math_clamp_ret = math.clamp(math_min_ret, 0.8, 1.5);
    Kit.Scale = math_clamp_ret;
    u3.UIScale.Scale = math_clamp_ret;
    u3.Size = UDim2.fromScale(1 / math_clamp_ret, 1 / math_clamp_ret);
    Kit.Base = Vector2.new(v14.X / math_clamp_ret, v14.Y / math_clamp_ret);

    if u5 and u1.Gui then
        local AbsolutePosition = u1.Gui.AbsolutePosition;
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.X > 0 then
            v14 = workspace_CurrentCamera.ViewportSize;
        end;

        u5.Position = UDim2.fromOffset(-AbsolutePosition.X / math_clamp_ret, (-GuiService:GetGuiInset().Y - AbsolutePosition.Y) / math_clamp_ret);
        u5.Size = UDim2.fromOffset(v14.X / math_clamp_ret, v14.Y / math_clamp_ret);

        if u6 then
            u6.Position = u5.Position;
            u6.Size = u5.Size;
        end;
    end;

    Kit.Compact = Kit.Base.Y < 600 and true or Kit.Base.X < 1000;
    local v15;

    if Kit.Base.X < 720 then
        v15 = Kit.Base.Y >= Kit.Base.X;
    else
        v15 = false;
    end;

    Kit.Narrow = v15;
    local v16, v17, v18 = topbarReserve(math_clamp_ret);
    Kit.TopbarLeft = v16;
    Kit.TopbarRight = v17;
    Kit.TopbarBottom = v18;
    Kit.MinTouch = not UserInputService.TouchEnabled and 0 or math.ceil(44 / math_clamp_ret - 1e-6);
    Kit.MinText = math.ceil(12 / math_clamp_ret - 1e-6);
    Kit.MinBody = math.ceil(14 / math_clamp_ret - 1e-6);
    local v19;

    if Kit.Narrow then
        v19 = 68 + Kit.TopbarBottom;
    else
        v19 = math.max(72, Kit.TopbarBottom + 4);
    end;

    Kit.TopInset = v19;
    u13.step(Kit.layoutState(u1.Gui and u1.Gui.AbsolutePosition));
end;

u11 = Kit.coalesce(relayout);

function u1.WindowSize(p20, p21) -- Line: 138
    -- upvalues: Kit (copy)
    local Base = Kit.Base;

    return math.min(Base.X - 24, p20), math.min(Base.Y - Kit.TopInset - 16, p21);
end;

local TextService = game:GetService("TextService");

local function tabTextWidth(u22, u23) -- Line: 150
    -- upvalues: TextService (copy)
    local success, result = pcall(function() -- Line: 151
        -- upvalues: TextService (ref), u22 (copy), u23 (copy)
        return TextService:GetTextSize(u22, u23, Enum.Font.BuilderSansBold, Vector2.new(100000, 100000)).X;
    end);

    return success and result and result or #u22 * u23 * 0.58;
end;

function u1.Window(u24) -- Line: 160
    -- upvalues: Kit (copy), u1 (copy), Festive (copy), new (copy), Theme (copy), TextService (copy), GuiService (copy)
    local u25 = u24.MaxSize or Vector2.new(1100, 640);
    local u26 = Kit.panel({
        Deco = true,
        Z = 5,
        Name = "Window_" .. u24.Name,
        Anchor = Vector2.new(0.5, 0.5),
        Pos = UDim2.new(0.5, 0, 0.5, Kit.TopInset / 2),
        Parent = u1.Layers.Windows
    });
    u26.Visible = false;
    Festive.window(u26);
    u26.SelectionGroup = true;
    u26.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    u26.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    u26.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    u26.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    u26.Active = true;
    local u27 = new("UIScale", {
        Scale = 1,
        Parent = u26
    });
    local u28 = new("Frame", {
        Name = "Veil",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ZIndex = 200,
        Active = false,
        Size = UDim2.fromScale(1, 1),
        Paint = {
            BackgroundColor3 = "Panel"
        },
        Parent = u26
    }, { Kit.corner(Theme.Radius.Large) });
    local u29 = new("Frame", {
        Name = "Header",
        BackgroundTransparency = 1,
        ZIndex = 6,
        Size = UDim2.new(1, -62, 0, 74),
        Position = UDim2.fromOffset(34, 12),
        Parent = u26
    });
    local u30 = Kit.text({
        Font = "Display",
        Size = 30,
        Color = "Accent",
        Z = 6,
        Truncate = true,
        Wrap = false,
        Text = string.upper(u24.Title or ""),
        Dim = UDim2.new(1, -80, 0, 38),
        Parent = u29
    });
    Kit.scaleDown(u30, 20);
    local u31 = Kit.text({
        Size = 15,
        Color = "TextDim",
        Z = 6,
        Truncate = true,
        Wrap = false,
        Text = u24.Subtitle or "",
        Dim = UDim2.new(1, -80, 0, 22),
        Pos = UDim2.fromOffset(0, 38),
        Parent = u29
    });
    local v32 = Kit.iconButton({
        Name = "Close",
        Text = "",
        Z = 7,
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, 0, 0, -2),
        Parent = u29
    });

    for _, v in { 45, -45 } do
        new("Frame", {
            BorderSizePixel = 0,
            ZIndex = 9,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(22, 3),
            Rotation = v,
            Paint = {
                BackgroundColor3 = "Text"
            },
            Parent = v32
        }, { Kit.corner(Theme.Radius.Pill) });
    end;

    local u33 = Kit.divider(0);
    u33.Position = UDim2.new(0, 20, 0, 80);
    u33.Size = UDim2.new(1, -40, 0, 14);
    u33.ZIndex = 6;
    u33.Parent = u26;
    local u34 = {};
    local u35, v36;

    if u24.Tabs then
        u35 = new("ScrollingFrame", {
            Name = "Tabs",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 6,
            Selectable = false,
            ScrollBarThickness = 0,
            ScrollingEnabled = false,
            Position = UDim2.fromOffset(10, 88),
            Size = UDim2.new(1, -20, 0, 70),
            ScrollingDirection = Enum.ScrollingDirection.X,
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
            Parent = u26
        }, { Kit.list(Enum.FillDirection.Horizontal, 8), new("UIPadding", {
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10),
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10)
            }) });
        u35:SetAttribute("ScrollKind", "List");
        u35:SetAttribute("PeekOK", true);
        v36 = 158;
    else
        u35 = nil;
        v36 = 98;
    end;

    local u37 = new("Frame", {
        Name = "Body",
        BackgroundTransparency = 1,
        ZIndex = 6,
        Position = UDim2.fromOffset(20, v36),
        Size = UDim2.new(1, -40, 1, -v36 - 16),
        Parent = u26
    });
    local u38 = {
        Close = nil,
        Tab = nil,
        Name = u24.Name,
        Frame = u26,
        Body = u37,
        Header = u29,
        Title = u30,
        Subtitle = u31,
        Tabs = u34,
        Props = u24,
        CloseButton = v32
    };
    local u39 = {
        Lines = 1,
        LineH = 20,
        TLines = 1,
        Token = 0,
        Right = 0
    };
    local u40 = nil;

    function u38.ShowActiveTab() -- Line: 232
        -- upvalues: u38 (copy), u35 (ref), u39 (copy)
        local Tab = u38.Tab;

        if not (u35 and (u35.ScrollingEnabled and (Tab and (u39.TabX and (u39.TabX[Tab] and u39.TabTotal))))) then
            return;
        end;

        local v41 = u35;
        local v42 = 1;

        while v41 and v41:IsA("GuiBase2d") do
            local v43 = v41:FindFirstChildOfClass("UIScale");

            if v43 then
                v42 = v42 * v43.Scale;
            end;

            v41 = v41.Parent;
        end;

        local v44 = (u39.TabX[Tab] - 10) * v42;
        local v45 = (u39.TabX[Tab] + u39.TabW[Tab] + 10) * v42;
        local v46 = u39.TabView * v42;
        local X = u35.CanvasPosition.X;

        if v44 < X then
            X = v44;
        elseif X + v46 < v45 then
            X = v45 - v46;
        end;

        local Vector2_new = Vector2.new;
        local math_max_ret = math.max(0, (u39.TabTotal - u39.TabView) * v42);
        u35.CanvasPosition = Vector2_new(math.clamp(X, 0, math_max_ret), 0);
    end;

    if u35 then
        u35:GetPropertyChangedSignal("AbsoluteSize"):Connect(u38.ShowActiveTab);
        u35:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(u38.ShowActiveTab);
    end;

    function u38.SetHeadRight(p47) -- Line: 263
        -- upvalues: u39 (copy), u40 (ref)
        if math.abs(p47 - u39.Right) > 1 then
            u39.Right = p47;
            u40();
        end;
    end;

    local function fitHeader(u48) -- Line: 269
        -- upvalues: u39 (copy), u31 (copy), Kit (ref), u30 (copy), u40 (ref)
        local v49 = u39;
        v49.Token = v49.Token + 1;
        local Token = u39.Token;
        task.spawn(function() -- Line: 272
            -- upvalues: u39 (ref), u31 (ref), Kit (ref), u48 (copy), u30 (ref), Token (copy), u40 (ref)
            local LineH = u39.LineH;
            local v50;

            if u31.Visible and u31.Text ~= "" then
                local v51;
                v51, LineH = Kit.lines(u31.Text, "Body", u31.TextSize, u48 - 62 - 80 - u39.Right);
                v50 = math.min(v51, 3);
            else
                v50 = 1;
            end;

            local v52 = (u30.Text == "" or Kit.measure(u30.Text, "Display", (math.max(20, Kit.MinText))).X <= u48 - 62 - 80 - u39.Right - 2) and 1 or 2;

            if Token == u39.Token and (v50 ~= u39.Lines or (LineH ~= u39.LineH or v52 ~= u39.TLines)) then
                u39.Lines = v50;
                u39.LineH = LineH;
                u39.TLines = v52;
                u40();
            end;
        end);
    end;

    u40 = function() -- Line: 288, Name: resize
        -- upvalues: Kit (ref), u24 (copy), u25 (copy), u1 (ref), u26 (copy), u31 (copy), u39 (copy), u30 (copy), u29 (copy), u33 (copy), u35 (ref), TextService (ref), u34 (copy), u38 (copy), u37 (copy), u40 (ref)
        local v53;

        if Kit.Narrow and u24.NarrowMaxH then
            v53 = math.max(u25.Y, u24.NarrowMaxH);
        else
            v53 = u25.Y;
        end;

        local u54, v55 = u1.WindowSize(u25.X, v53);
        u26.Size = UDim2.fromOffset(u54, v55);
        u26.Position = UDim2.new(0.5, 0, 0.5, Kit.TopInset / 2);
        local v56 = Kit.Base.Y < 520;
        u31.Visible = not v56;
        local v57 = u39.Lines <= 1 and 22 or u39.Lines * u39.LineH + 2;
        u31.TextWrapped = u39.Lines > 1;
        u31.Size = UDim2.new(1, -80 - u39.Right, 0, v57);
        local v58 = (v56 or u39.TLines <= 1) and 38 or 60;
        u30.Size = UDim2.new(1, -80 - u39.Right, 0, v58);
        u31.Position = UDim2.fromOffset(0, v58);
        local v59 = v56 and 50 or v58 + v57 + 14;
        u29.Size = UDim2.new(1, -62, 0, v59);
        local v60 = v56 and 60 or v59 + 6;
        u33.Position = UDim2.new(0, 20, 0, v60);
        u33.Size = UDim2.new(1, v56 and -110 or -40, 0, 14);
        local v61 = v60 + 18;

        if u35 then
            local math_max_ret = math.max(50, Kit.MinTouch);
            u35.Position = UDim2.fromOffset(10, v61 - 10);
            u35.Size = UDim2.new(1, -20, 0, math_max_ret + 20);
            local v62 = #u24.Tabs;
            local math_min_ret = math.min(200, (u54 - 40 - (v62 - 1) * 8) / v62);
            local MinText = Kit.MinText;
            local v63 = 12 / math.max(Kit.Scale or 1, 0.01) - 1e-6;
            local math_ceil_ret = math.ceil(v63);
            local math_max_ret2 = math.max(MinText, math_ceil_ret);
            local v64 = math_min_ret - 22;
            local u65 = 16;

            for _, v in u24.Tabs do
                local Text = v.Text;
                local success, result = pcall(function() -- Line: 151
                    -- upvalues: TextService (ref), Text (copy), u65 (copy)
                    return TextService:GetTextSize(Text, u65, Enum.Font.BuilderSansBold, Vector2.new(100000, 100000)).X;
                end);
                local v66 = success and result and result or #Text * u65 * 0.58;

                if v64 < v66 then
                    local math_floor_ret = math.floor(u65 * v64 / v66);
                    u65 = math.max(math_max_ret2, math_floor_ret);
                end;
            end;

            local v67 = false;

            for _, v in u24.Tabs do
                local Text = v.Text;
                local success, result = pcall(function() -- Line: 151
                    -- upvalues: TextService (ref), Text (copy), u65 (copy)
                    return TextService:GetTextSize(Text, u65, Enum.Font.BuilderSansBold, Vector2.new(100000, 100000)).X;
                end);

                if v64 < (success and result and result or #Text * u65 * 0.58) then
                    v67 = true;
                end;
            end;

            local v68 = nil;
            local v69;

            if v67 then
                local v70 = 0;

                for _, v in u24.Tabs do
                    local Text = v.Text;
                    local success, result = pcall(function() -- Line: 151
                        -- upvalues: TextService (ref), Text (copy), u65 (copy)
                        return TextService:GetTextSize(Text, u65, Enum.Font.BuilderSansBold, Vector2.new(100000, 100000)).X;
                    end);
                    v70 = v70 + (math.ceil(success and result and result or #Text * u65 * 0.58) + 2);
                end;

                v69 = math.floor((u54 - 40 - (v62 - 1) * 8 - v70) / v62);

                if v69 >= 16 then
                    v67 = false;
                else
                    v69 = v68;
                end;
            else
                v69 = v68;
            end;

            u39.TabX = {};
            u39.TabW = {};
            local v71 = 10;

            for i, v in u24.Tabs do
                local v72 = u34[v.Id];
                local v73;

                if v67 then
                    local MinTouch = Kit.MinTouch;
                    local Text = v.Text;
                    local success, result = pcall(function() -- Line: 151
                        -- upvalues: TextService (ref), Text (copy), u65 (copy)
                        return TextService:GetTextSize(Text, u65, Enum.Font.BuilderSansBold, Vector2.new(100000, 100000)).X;
                    end);
                    local math_ceil_ret2 = math.ceil((success and result and result or #Text * u65 * 0.58) + 34);
                    v73 = math.max(MinTouch, math_ceil_ret2);
                elseif v69 then
                    local Text = v.Text;
                    local success, result = pcall(function() -- Line: 151
                        -- upvalues: TextService (ref), Text (copy), u65 (copy)
                        return TextService:GetTextSize(Text, u65, Enum.Font.BuilderSansBold, Vector2.new(100000, 100000)).X;
                    end);
                    v73 = math.ceil(success and result and result or #Text * u65 * 0.58) + 2 + v69;
                else
                    v73 = math_min_ret;
                end;

                if v72 then
                    v72.Size = UDim2.fromOffset(v73, math_max_ret);
                    v72.Label.TextWrapped = false;
                    Kit.minText(v72.Label, u65);
                end;

                local TabW = u39.TabW;
                local Id = v.Id;
                u39.TabX[v.Id] = v71;
                TabW[Id] = v73;
                v71 = v71 + (v73 + (i < v62 and 8 or 0));
            end;

            u39.TabTotal = v71 + 10;
            u39.TabView = u54 - 40 + 20;
            u35.ScrollingEnabled = v67;
            u35.CanvasSize = UDim2.fromOffset(not v67 and 0 or u39.TabTotal, 0);

            if v67 then
                u38.ShowActiveTab();
            else
                u35.CanvasPosition = Vector2.zero;
            end;

            v61 = v61 + (math_max_ret + 10);
        end;

        u37.Position = UDim2.fromOffset(20, v61);
        u37.Size = UDim2.new(1, -40, 1, -v61 - 16);

        if u38.OnLayout then
            u38.OnLayout(u54 - 40, v55 - v61 - 16);
        end;

        if not v56 then
            local v74 = u39;
            v74.Token = v74.Token + 1;
            local Token = u39.Token;
            task.spawn(function() -- Line: 272
                -- upvalues: u39 (ref), u31 (ref), Kit (ref), u54 (copy), u30 (ref), Token (copy), u40 (ref)
                local LineH = u39.LineH;
                local v75;

                if u31.Visible and u31.Text ~= "" then
                    local v76;
                    v76, LineH = Kit.lines(u31.Text, "Body", u31.TextSize, u54 - 62 - 80 - u39.Right);
                    v75 = math.min(v76, 3);
                else
                    v75 = 1;
                end;

                local v77 = (u30.Text == "" or Kit.measure(u30.Text, "Display", (math.max(20, Kit.MinText))).X <= u54 - 62 - 80 - u39.Right - 2) and 1 or 2;

                if Token == u39.Token and (v75 ~= u39.Lines or (LineH ~= u39.LineH or v77 ~= u39.TLines)) then
                    u39.Lines = v75;
                    u39.LineH = LineH;
                    u39.TLines = v77;
                    u40();
                end;
            end);
        end;
    end;

    function u38.Relayout() -- Line: 385
        -- upvalues: u40 (ref)
        u40();
    end;

    for _, v in { u31, u30 } do
        v:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 389
            -- upvalues: u26 (copy), u40 (ref)
            if u26.Visible then
                u40();
            end;
        end);
    end;

    if u24.Tabs then
        for i, v in u24.Tabs do
            u34[v.Id] = Kit.button({
                Style = "Ghost",
                TextSize = 16,
                Z = 7,
                Text = v.Text,
                Size = UDim2.fromOffset(160, 50),
                Order = i,
                Parent = u35,

                OnClick = function() -- Line: 398, Name: OnClick
                    -- upvalues: u38 (copy), v (copy)
                    u38.SetTab(v.Id);
                end
            });
        end;
    end;

    function u38.MarkTab(p78) -- Line: 404
        -- upvalues: u38 (copy), u34 (copy), Kit (ref)
        u38.Tab = p78;

        for i, v in u34 do
            Kit.setStyle(v, i == p78 and "Gold" or "Ghost");
            v:SetAttribute("Active", i == p78);
        end;

        u38.ShowActiveTab();
    end;

    function u38.SetTab(p79) -- Line: 413
        -- upvalues: u38 (copy), u24 (copy)
        u38.MarkTab(p79);

        if u24.OnTab then
            u24.OnTab(p79);
        end;
    end;

    function u38.IsOpen() -- Line: 419
        -- upvalues: u26 (copy)
        return u26.Visible;
    end;

    function u38.Open(p80) -- Line: 422
        -- upvalues: u1 (ref), u24 (copy), u38 (copy), u26 (copy), GuiService (ref), u40 (ref), u27 (copy), Kit (ref), Theme (ref), u28 (copy)
        if u1.Playing and not u24.AllowWhilePlaying then
            return;
        end;

        if not u24.Modal then
            for _, v in table.clone(u1.Stack) do
                if v ~= u38 and not v.Props.Modal then
                    v.Close(true);
                end;
            end;
        end;

        if not u26.Visible then
            u38.PrevSelection = GuiService.SelectedObject;
            table.insert(u1.Stack, u38);
            u26.Visible = true;
            u40();
            u27.Scale = 0.92;
            u26.Position = UDim2.new(0.5, 0, 0.5, Kit.TopInset / 2 + 28);
            Kit.tween(u27, Theme.Motion.Open, {
                Scale = 1
            }, Theme.Motion.EaseBack);
            Kit.tween(u26, Theme.Motion.Open, {
                Position = UDim2.new(0.5, 0, 0.5, Kit.TopInset / 2)
            });
            u28.BackgroundTransparency = 0;
            Kit.tween(u28, Theme.Motion.Open * 0.8, {
                BackgroundTransparency = 1
            }, Theme.Motion.EaseSoft);
            u1.UpdateDim();
            Kit.sound("Click");
        end;

        if u24.OnOpen then
            u24.OnOpen(p80);
        end;

        u1.FocusWindow(u38);
    end;

    function u38.Close(p81) -- Line: 453
        -- upvalues: u26 (copy), u1 (ref), u38 (copy), u24 (copy), Kit (ref), Theme (ref), u27 (copy), u28 (copy), GuiService (ref)
        if not u26.Visible then
            return;
        end;

        local table_find_ret = table.find(u1.Stack, u38);

        if table_find_ret then
            table.remove(u1.Stack, table_find_ret);
        end;

        if u24.OnClose then
            u24.OnClose();
        end;

        local v82 = Kit.Reduced() and 0.15 or Theme.Motion.Close;
        Kit.tween(u27, Theme.Motion.Close, {
            Scale = 0.95
        }, Theme.Motion.EaseOut, Enum.EasingDirection.In);
        Kit.tween(u26, Theme.Motion.Close, {
            Position = UDim2.new(0.5, 0, 0.5, Kit.TopInset / 2 + 20)
        }, Theme.Motion.EaseOut, Enum.EasingDirection.In);
        Kit.tween(u28, v82, {
            BackgroundTransparency = 0
        }, Theme.Motion.EaseSoft, Enum.EasingDirection.In);
        task.delay(v82, function() -- Line: 470
            -- upvalues: u1 (ref), u38 (ref), u26 (ref), u28 (ref)
            if not table.find(u1.Stack, u38) then
                u26.Visible = false;
                u28.BackgroundTransparency = 1;
            end;
        end);
        u1.UpdateDim();

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u26) then
            local PrevSelection = u38.PrevSelection;
            local v83 = PrevSelection and (PrevSelection.Parent and PrevSelection.Visible) and not PrevSelection:IsDescendantOf(u26);

            if not v83 then
                PrevSelection = nil;
            end;

            GuiService.SelectedObject = PrevSelection;
            local v84 = u1.Stack[#u1.Stack];

            if not v83 and v84 then
                u1.FocusWindow(v84);
            end;
        end;

        if not p81 then
            Kit.sound("Click");
        end;
    end;

    v32.Activated:Connect(function() -- Line: 491
        -- upvalues: u38 (copy)
        u38.Close();
    end);
    Kit.Resized:Connect(function() -- Line: 494
        -- upvalues: u26 (copy), u40 (ref)
        if u26.Visible then
            u40();
        end;
    end);
    u40();
    u1.Windows[u24.Name] = u38;

    return u38;
end;

local function onScreen(p85, p86) -- Line: 506
    local v87 = p85;

    while p85 and p85 ~= p86 do
        if p85:IsA("GuiObject") and not p85.Visible then
            return false;
        end;

        p85 = p85.Parent;
    end;

    local AbsoluteSize = v87.AbsoluteSize;

    if AbsoluteSize.X < 2 or AbsoluteSize.Y < 2 then
        return false;
    end;

    local v88 = v87.AbsolutePosition + AbsoluteSize / 2;
    local Parent = v87.Parent;

    while Parent and Parent ~= p86 do
        if Parent:IsA("ScrollingFrame") or Parent:IsA("GuiObject") and Parent.ClipsDescendants then
            local AbsolutePosition = Parent.AbsolutePosition;
            local AbsoluteSize2 = Parent.AbsoluteSize;

            if v88.X < AbsolutePosition.X or (v88.Y < AbsolutePosition.Y or (v88.X > AbsolutePosition.X + AbsoluteSize2.X or v88.Y > AbsolutePosition.Y + AbsoluteSize2.Y)) then
                return false;
            end;
        end;

        Parent = Parent.Parent;
    end;

    return true;
end;

u1.OnScreen = onScreen;

function u1.PrimaryButton(p89) -- Line: 536
    -- upvalues: onScreen (copy)
    local v90 = p89.Props.Selection and p89.Props.Selection();

    if v90 and (v90.Parent and onScreen(v90, p89.Frame.Parent)) then
        return v90;
    end;

    local v91 = nil;
    local v92 = nil;
    local v93 = nil;
    local v94 = nil;

    for _, descendant in p89.Body:GetDescendants() do
        if descendant:IsA("GuiButton") and (descendant.Selectable and (descendant.Active and onScreen(descendant, p89.Frame.Parent))) then
            local AbsolutePosition = descendant.AbsolutePosition;
            local v95 = math.floor(AbsolutePosition.Y / 8) * 100000 + AbsolutePosition.X;

            if descendant:GetAttribute("Style") == "Gold" and (not v91 or v95 < v92) then
                v92 = v95;
                v91 = descendant;
            end;

            if not v93 or v95 < v94 then
                v94 = v95;
                v93 = descendant;
            end;
        end;
    end;

    if v91 or v93 then
        return v91 or v93;
    end;

    local v96 = p89.Tab and p89.Tabs[p89.Tab];

    if v96 and onScreen(v96, p89.Frame.Parent) then
        return v96;
    end;

    return p89.CloseButton;
end;

local function linkWindow(p97, p98) -- Line: 566
    if not p98 then
        return;
    end;

    for _, v in p97.Tabs do
        v.NextSelectionDown = p98;
    end;

    p97.CloseButton.NextSelectionDown = p97.Props.Tabs and p97.Props.Tabs[1] and p97.Tabs[p97.Props.Tabs[1].Id] or p98;
    local v99;

    if p97.Tab then
        v99 = p97.Tabs[p97.Tab];
    else
        v99 = nil;
    end;

    p97.CloseButton.NextSelectionLeft = v99;
end;

function u1.FocusWindow(u100, p101) -- Line: 578
    -- upvalues: u2 (ref), u1 (copy), linkWindow (copy), GuiService (copy)
    if not (p101 or u2.Input and u2.Input:DeviceKind() == "Gamepad") then
        return;
    end;

    task.defer(function() -- Line: 582
        -- upvalues: u100 (copy), u1 (ref), linkWindow (ref), GuiService (ref)
        if not u100.IsOpen() or u1.Stack[#u1.Stack] ~= u100 then
            return;
        end;

        local Toasts = u1.Screens.Toasts;

        if Toasts and (Toasts.ModalOpen and Toasts.ModalOpen()) then
            return;
        end;

        local v102 = u1.PrimaryButton(u100);
        linkWindow(u100, v102);
        GuiService.SelectedObject = v102;
    end);
end;

function u1.CycleTab(p103) -- Line: 597
    -- upvalues: u1 (copy), Kit (copy)
    local v104 = u1.Stack[#u1.Stack];
    local v105;

    if v104 then
        v105 = v104.Props.Tabs;
    else
        v105 = v104;
    end;

    if not v105 or #v105 < 2 then
        return false;
    end;

    local v106 = 1;

    for i, v in v105 do
        if v.Id == v104.Tab then
            v106 = i;
        end;
    end;

    local v107 = nil;

    for i = 1, #v105 - 1 do
        local v108 = v105[(v106 - 1 + p103 * i) % #v105 + 1];
        local v109 = v104.Tabs[v108.Id];

        if v109 and v109.Visible then
            v107 = v108;
            break;
        end;

        local _ = i;
    end;

    if not v107 then
        return false;
    end;

    v104.SetTab(v107.Id);
    Kit.sound("Tick");
    u1.FocusWindow(v104, true);

    return true;
end;

u1.StackListeners = {};

function u1.UpdateDim() -- Line: 629
    -- upvalues: u1 (copy), Kit (copy), u5 (ref), Theme (copy), u6 (ref), u7 (ref), u2 (ref)
    local v110 = #u1.Stack > 0;
    Kit.tween(u5, Theme.Motion.Short, {
        BackgroundTransparency = v110 and 0.45 or 1
    });
    u5.Active = v110;
    Kit.windowUp(v110);

    for i, v in u1.Stack do
        v.Frame.ZIndex = 4 + i * 2;
    end;

    if u6 then
        local v111 = #u1.Stack > 1;
        u6.ZIndex = #u1.Stack * 2 + 3;
        u6.Visible = v111;
        u6.Active = v111;
    end;

    if u1.Layers and u1.Layers.HUDSide then
        u1.Layers.HUDSide.Visible = not v110;
    end;

    if u1.Gui and not u1.CursorFree then
        u1.CursorFree = Instance.new("TextButton");
        u1.CursorFree.Name = "CursorFree";
        u1.CursorFree.Text = "";
        u1.CursorFree.BackgroundTransparency = 1;
        u1.CursorFree.Size = UDim2.fromOffset(1, 1);
        u1.CursorFree.Selectable = false;
        u1.CursorFree.Active = false;
        u1.CursorFree.AutoButtonColor = false;
        u1.CursorFree.Modal = true;
        u1.CursorFree.Visible = false;
        u1.CursorFree.Parent = u1.Gui;
    end;

    if u1.CursorFree then
        u1.CursorFree.Visible = v110;
    end;

    if u7 == nil then
        local success, result = pcall(require, script.Parent.Parent.Gameplay.Input);

        if not (success and (type(result) == "table" and result.HideTouchControls)) then
            result = false;
        end;

        u7 = result;
    end;

    if u7 then
        u7.HideTouchControls("Menu", v110);
    end;

    for _, v in u1.StackListeners do
        task.defer(v, v110);
    end;

    if u2 and (u2.Input and u2.Input.SetContext) then
        u2.Input.SetContext("Menu", v110);
    end;
end;

function u1.Open(p112, p113) -- Line: 697
    -- upvalues: u1 (copy)
    local v114 = u1.Windows[p112];

    if v114 then
        v114.Open(p113);
    end;
end;

function u1.Close(p115) -- Line: 704
    -- upvalues: u1 (copy)
    local v116 = u1.Windows[p115];

    if v116 then
        v116.Close();
    end;
end;

function u1.Toggle(p117, p118) -- Line: 711
    -- upvalues: u1 (copy)
    local v119 = u1.Windows[p117];

    if not v119 then
        return;
    end;

    if v119.IsOpen() then
        v119.Close();

        return;
    end;

    v119.Open(p118);
end;

function u1.CloseAll() -- Line: 723
    -- upvalues: u1 (copy)
    for _, v in table.clone(u1.Stack) do
        v.Close(true);
    end;
end;

function u1.CloseTop() -- Line: 729
    -- upvalues: u1 (copy)
    local v120 = u1.Stack[#u1.Stack];

    if not v120 then
        return false;
    end;

    v120.Close();

    return true;
end;

function u1.SetGameplayVisible(p121) -- Line: 739
    -- upvalues: u1 (copy)
    local v122 = p121 == true;

    if u1.Playing == v122 then
        return;
    end;

    u1.Playing = v122;

    if v122 then
        for _, v in table.clone(u1.Stack) do
            if not v.Props.AllowWhilePlaying then
                v.Close(true);
            end;
        end;
    end;

    for _, v in u1.Screens do
        if v.OnGameplay then
            pcall(v.OnGameplay, v122);
        end;
    end;
end;

function u1.Start(u123) -- Line: 760
    -- upvalues: u2 (ref), Kit (copy), u1 (copy), Players (copy), u4 (ref), new (copy), u3 (ref), u5 (ref), u6 (ref), u11 (ref), GuiService (copy), relayout (copy), u13 (copy), ContextActionService (copy), UserInputService (copy), PadListen (copy)
    u2 = u123;
    Kit.Ctx = u123;
    u1.Ctx = u123;
    local v124 = u123.PlayerGui or Players.LocalPlayer and Players.LocalPlayer:WaitForChild("PlayerGui");
    u4 = new("ScreenGui", {
        Name = "JBS_Backdrop",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 9,
        ScreenInsets = Enum.ScreenInsets.None,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    });
    u1.Backdrop = u4;
    local v125 = new("ScreenGui", {
        Name = "JBS_UI",
        ResetOnSpawn = false,
        IgnoreGuiInset = false,
        DisplayOrder = 10,
        ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    });
    u1.Gui = v125;
    Kit.Gui = v125;
    Kit.watchLanes(v124);
    u3 = new("Frame", {
        Name = "Root",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Parent = v125
    }, { new("UIScale", {
            Name = "UIScale",
            Scale = 1
        }) });
    u1.Root = u3;
    u1.Layers = {};

    for i, v in { "HUD", "Overlay", "Windows", "Modal", "Toast" } do
        u1.Layers[v] = new("Frame", {
            BackgroundTransparency = 1,
            Name = v,
            Size = UDim2.fromScale(1, 1),
            ZIndex = i * 10,
            Parent = u3
        });
    end;

    u1.Layers.HUDSide = new("Frame", {
        Name = "Side",
        BackgroundTransparency = 1,
        ZIndex = 5,
        Size = UDim2.fromScale(1, 1),
        Parent = u1.Layers.HUD
    });
    u5 = new("Frame", {
        Name = "Dim",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ZIndex = 25,
        Size = UDim2.fromScale(1, 1),
        Paint = {
            BackgroundColor3 = "Dim"
        },
        Parent = u3
    });

    local function outsideTarget() -- Line: 792
        -- upvalues: u1 (ref)
        local v126 = u1.Stack[#u1.Stack];
        local Toasts = u1.Screens.Toasts;

        if v126 and not (v126.Props.Sticky or Toasts and (Toasts.ModalOpen and Toasts.ModalOpen())) then
            return v126.Frame;
        end;

        return nil;
    end;

    Kit.onPressOutside(u5, outsideTarget, u1.CloseTop);
    u6 = new("TextButton", {
        Name = "StackShade",
        Text = "",
        AutoButtonColor = false,
        Selectable = false,
        BorderSizePixel = 0,
        BackgroundTransparency = 0.4,
        Visible = false,
        ZIndex = 5,
        Size = UDim2.fromScale(1, 1),
        Paint = {
            BackgroundColor3 = "Dim"
        },
        Parent = u1.Layers.Windows
    });
    pcall(function() -- Line: 805
        -- upvalues: u6 (ref)
        u6.InputSink = Enum.InputSink.All;
    end);
    Kit.onPressOutside(u6, outsideTarget, u1.CloseTop);
    u4.Parent = v124;
    v125.Parent = v124;
    v125:GetPropertyChangedSignal("AbsoluteSize"):Connect(u11);
    v125:GetPropertyChangedSignal("AbsolutePosition"):Connect(u11);
    GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(u11);
    relayout();
    u123.Settings.Changed:Connect(function(p127) -- Line: 818, Name: applySettings
        -- upvalues: Kit (ref)
        Kit.SetHighContrast(p127.HighContrast == true);
    end);
    local v128 = u123.Settings.Get();
    Kit.SetHighContrast(v128.HighContrast == true);

    for _, v in u1.ScreenModules do
        local v129 = script.Parent:FindFirstChild(v);

        if v129 then
            local success, result = pcall(require, v129);

            if success and (type(result) == "table" and result.Start) then
                local success2, result2 = pcall(result.Start, u1, u123);

                if not success2 then
                    warn("[JBS UI] " .. v .. " failed to start: " .. tostring(result2));
                end;

                u1.Screens[v] = result;
            else
                warn("[JBS UI] could not load " .. v .. ": " .. tostring(result));
            end;
        end;
    end;

    local function adopt(p130) -- Line: 843
        -- upvalues: u1 (ref)
        if p130 ~= u1.Layers.HUDSide and (p130.Name ~= "TopBar" and (p130:IsA("GuiObject") and p130.Parent == u1.Layers.HUD)) then
            p130.Parent = u1.Layers.HUDSide;
        end;
    end;

    for _, child in u1.Layers.HUD:GetChildren() do
        if child ~= u1.Layers.HUDSide and (child.Name ~= "TopBar" and (child:IsA("GuiObject") and child.Parent == u1.Layers.HUD)) then
            child.Parent = u1.Layers.HUDSide;
        end;
    end;

    u1.Layers.HUD.ChildAdded:Connect(function(p131) -- Line: 851
        -- upvalues: adopt (copy)
        task.defer(adopt, p131);
    end);
    u1.UpdateDim();
    u13.full();
    u11();

    if u123.Gameplay and u123.Gameplay.ModeChanged then
        u123.Gameplay.ModeChanged:Connect(function() -- Line: 863
            -- upvalues: u1 (ref), u123 (copy)
            u1.SetGameplayVisible(u123.Gameplay:IsPlaying());
        end);
        u1.SetGameplayVisible(u123.Gameplay:IsPlaying());
    end;

    if not u123.Mock then
        local function isLane(p132) -- Line: 872
            -- upvalues: u123 (copy)
            local v133 = p132 and u123.Input;

            if v133 then
                if u123.Input.IsLaneKey == nil then
                    v133 = false;
                else
                    v133 = u123.Input.IsLaneKey(p132.KeyCode);
                end;
            end;

            return v133;
        end;

        ContextActionService:BindActionAtPriority("JBS_UIBack", function(p134, p135, p136) -- Line: 875
            -- upvalues: u123 (copy), u1 (ref), GuiService (ref)
            if p135 == Enum.UserInputState.Begin then
                local v137 = p136 and u123.Input;

                if v137 then
                    if u123.Input.IsLaneKey == nil then
                        v137 = false;
                    else
                        v137 = u123.Input.IsLaneKey(p136.KeyCode);
                    end;
                end;

                if not v137 then
                    local Toasts = u1.Screens.Toasts;

                    if Toasts and (Toasts.BackModal and Toasts.BackModal()) then
                        return Enum.ContextActionResult.Sink;
                    end;

                    if u1.CloseTop() then
                        return Enum.ContextActionResult.Sink;
                    end;

                    local SelectedObject = GuiService.SelectedObject;

                    if not (SelectedObject and (u1.Layers.Toast and SelectedObject:IsDescendantOf(u1.Layers.Toast))) then
                        return Enum.ContextActionResult.Pass;
                    end;

                    GuiService.SelectedObject = nil;

                    return Enum.ContextActionResult.Sink;
                end;
            end;

            return Enum.ContextActionResult.Pass;
        end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonB);
        ContextActionService:BindActionAtPriority("JBS_UIFocus", function(p138, p139, p140) -- Line: 895
            -- upvalues: u123 (copy), u1 (ref), GuiService (ref)
            local v141 = p140 and u123.Input;

            if v141 then
                if u123.Input.IsLaneKey == nil then
                    v141 = false;
                else
                    v141 = u123.Input.IsLaneKey(p140.KeyCode);
                end;
            end;

            if v141 then
                return Enum.ContextActionResult.Pass;
            end;

            if p139 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Sink;
            end;

            local Toasts = u1.Screens.Toasts;
            local v142;

            if #u1.Stack > 0 then
                v142 = true;
            else
                v142 = Toasts and Toasts.ModalOpen and Toasts.ModalOpen();
            end;

            local Audience = u1.Screens.Audience;
            local v143 = u1.Playing and (not v142 and (Audience and Audience.BarFirst)) and Audience.BarFirst();

            if v143 then
                if GuiService.SelectedObject then
                    v143 = nil;
                end;

                GuiService.SelectedObject = v143;

                return Enum.ContextActionResult.Sink;
            end;

            if u1.Playing or v142 then
                return Enum.ContextActionResult.Sink;
            end;

            local TopBar = u1.Screens.TopBar;

            if not (TopBar and TopBar.FirstButton) then
                return Enum.ContextActionResult.Pass;
            end;

            local v144;

            if GuiService.SelectedObject then
                v144 = nil;
            else
                v144 = TopBar.FirstButton();
            end;

            GuiService.SelectedObject = v144;

            return Enum.ContextActionResult.Sink;
        end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonSelect);
        ContextActionService:BindActionAtPriority("JBS_UITabs", function(p145, p146, p147) -- Line: 925
            -- upvalues: u123 (copy), u1 (ref)
            if p146 == Enum.UserInputState.Begin then
                local v148 = p147 and u123.Input;

                if v148 then
                    if u123.Input.IsLaneKey == nil then
                        v148 = false;
                    else
                        v148 = u123.Input.IsLaneKey(p147.KeyCode);
                    end;
                end;

                if not (v148 or u1.Playing) then
                    local Toasts = u1.Screens.Toasts;

                    if Toasts and (Toasts.ModalOpen and Toasts.ModalOpen()) then
                        return Enum.ContextActionResult.Sink;
                    end;

                    if u1.CycleTab(p147.KeyCode == Enum.KeyCode.ButtonL1 and -1 or 1) then
                        return Enum.ContextActionResult.Sink;
                    end;

                    return Enum.ContextActionResult.Pass;
                end;
            end;

            return Enum.ContextActionResult.Pass;
        end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1);
        UserInputService.LastInputTypeChanged:Connect(function(p149) -- Line: 940
            -- upvalues: GuiService (ref), PadListen (ref), u1 (ref)
            if not p149.Name:find("^Gamepad") or (GuiService.SelectedObject or PadListen.Busy()) then
                return;
            end;

            local Toasts = u1.Screens.Toasts;

            if Toasts and (Toasts.ModalOpen and Toasts.ModalOpen()) then
                if Toasts.FocusModal then
                    Toasts.FocusModal();
                end;

                return;
            end;

            local v150 = u1.Stack[#u1.Stack];

            if v150 then
                u1.FocusWindow(v150, true);
            end;
        end);
    end;

    return u1;
end;

function u1.Toast(p151, p152) -- Line: 962
    -- upvalues: u1 (copy)
    local Toasts = u1.Screens.Toasts;

    if Toasts then
        Toasts.Show(p151, p152);
    end;
end;

function u1.Prompt(p153) -- Line: 971
    -- upvalues: u1 (copy)
    local Toasts = u1.Screens.Toasts;

    if Toasts and Toasts.Prompt then
        return Toasts.Prompt(p153);
    end;

    local v154 = p153 and (p153.Text or "") or "";

    if p153 then
        p153 = p153.Style;
    end;

    u1.Toast(v154, p153);

    return nil;
end;

function u1.Confirm(p155, p156) -- Line: 981
    -- upvalues: u1 (copy)
    local Toasts = u1.Screens.Toasts;

    if Toasts then
        Toasts.Confirm(p155, p156);

        return;
    end;

    if p156 then
        p156(false);
    end;
end;

return u1;