-- Decompiled with Potassium's decompiler.

local ContextActionService = game:GetService("ContextActionService");
local ContentProvider = game:GetService("ContentProvider");
local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Throwables = require(Shared.Throwables);
local v1 = {};
local u2 = { {
        Side = "Positive",
        Mark = "👍"
    }, {
        Side = "Negative",
        Mark = "👎"
    } };

local function tabH(p3) -- Line: 39
    return math.max(36, p3.MinTouch or 0);
end;

function v1.Under(p4) -- Line: 42
    return 5 + math.max(36, p4.MinTouch or 0) * p4.SMALL;
end;

function v1.New(u5, u6, u7) -- Line: 46
    -- upvalues: Throwables (copy), u2 (copy), GuiService (copy), ContextActionService (copy), ContentProvider (copy), UserInputService (copy)
    local Kit = u5.Kit;
    local State = u6.State;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local SMALL = Kit.SMALL;
    local u8 = {
        IsOpen = false,
        Mode = nil,
        Key = nil,
        Shows = false,
        Over = false,
        Cells = {},
        Marks = {},
        Conns = {}
    };
    local u9 = new("Frame", {
        Name = "ThrowSkins",
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 21,
        Size = UDim2.fromOffset(62, 36),
        Parent = u5.Layers.Overlay
    }, { new("UIScale", {
            Name = "Small",
            Scale = SMALL
        }) });
    local u10 = Kit.button({
        Name = "Skins",
        Text = "Skins",
        Style = "Ghost",
        TextSize = 14,
        Z = 21,
        Anchor = Vector2.new(0.5, 0.5),
        Pos = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Parent = u9,

        OnClick = function() -- Line: 59, Name: OnClick
            -- upvalues: u8 (copy)
            if u8.IsOpen then
                u8.Close();

                return;
            end;

            u8.Open();
        end
    });
    local Label = u10.Label;
    local Label2 = u10.Label;
    local UDim2_new_ret = UDim2.new(1, -4, 1, 0);
    local UDim2_fromOffset_ret = UDim2.fromOffset(2, 0);
    Label.Size = UDim2_new_ret;
    Label2.Position = UDim2_fromOffset_ret;
    Kit.small(u9);
    Kit.scaleDown(u10.Label, 12);
    u8.Tab = u10;
    u8.Holder = u9;
    local u11 = Kit.panel({
        Name = "ThrowPicker",
        Z = 26,
        Transparency = 0.02,
        Deco = false,
        Size = UDim2.fromOffset(354, 122),
        Parent = u5.Layers.Overlay
    });
    u11.Visible = false;
    u11.Active = true;
    u11.SelectionGroup = true;
    local u12 = nil;
    local u13 = 0;
    local u14 = false;
    local u15 = 0;
    local u16 = 0;

    for _, v in { "Up", "Down", "Left", "Right" } do
        u11["SelectionBehavior" .. v] = Enum.SelectionBehavior.Stop;
    end;

    local u17 = new("UIScale", {
        Name = "Pop",
        Scale = SMALL,
        Parent = u11
    });
    u8.Panel = u11;

    local function lockPress(p18) -- Line: 80
        -- upvalues: Kit (copy), Theme (copy), u12 (ref), u13 (ref), u14 (ref), u6 (copy), Throwables (ref), u5 (copy)
        if not Kit.Reduced() then
            p18.Lock.Rotation = 16;
            Kit.tween(p18.Lock, Theme.Motion.Medium, {
                Rotation = 0
            }, Enum.EasingStyle.Elastic);
        end;

        local Def = p18.Def;
        local os_clock_ret = os.clock();
        u12 = Def;
        u13 = os_clock_ret;

        if u14 then
            return;
        end;

        u14 = true;
        local success, result = pcall(u6.Actions.Call, "Buy", {
            key = Throwables.Pass
        });
        task.delay(1, function() -- Line: 91
            -- upvalues: u14 (ref)
            u14 = false;
        end);

        if success then
            if result and (not result.ok and result.err) then
                u5.Toast(result.err, "Info");
            end;

            return;
        end;

        u5.Toast("Something went wrong. Please try again.", "Error");
    end;

    local function pick(p19) -- Line: 100
        -- upvalues: u12 (ref), u7 (copy), u8 (copy), u15 (ref)
        u12 = nil;
        u7.Pick(p19);
        u8.Refresh();

        if u8.Over then
            u15 = u15 + 1;
            local u20 = u15;
            task.delay(1.4, function() -- Line: 108
                -- upvalues: u15 (ref), u20 (copy), u8 (ref)
                if u15 == u20 then
                    u8.ShutItself();
                end;
            end);
        end;
    end;

    for i, v in u2 do
        u8.Marks[i] = Kit.text({
            Size = 15,
            Z = 27,
            Wrap = false,
            Name = "Mark" .. i,
            Text = v.Mark,
            Dim = UDim2.fromOffset(20, 20),
            Anchor = Vector2.new(0.5, 0.5),
            X = Enum.TextXAlignment.Center,
            Parent = u11
        });
        u8.Marks[i].TextColor3 = Color3.new(1, 1, 1);
        local v21 = i;
        local v22 = v;
        local v23 = 0;

        for _, v2 in Throwables.List do
            if v2.Side == v22.Side then
                v23 = v23 + 1;
                local u24 = {
                    Def = v2,
                    Row = v21,
                    Col = v23
                };
                local v25 = Kit.button({
                    Style = "Ghost",
                    Z = 27,
                    TextSize = 13,
                    Name = v2.Id,
                    Text = v2.Short,
                    Size = UDim2.fromOffset(60, 62),
                    Anchor = Vector2.new(0.5, 0.5),
                    Parent = u11,

                    OnClick = function() -- Line: 127, Name: OnClick
                        -- upvalues: v2 (copy), u7 (copy), pick (copy), lockPress (copy), u24 (copy)
                        if v2.Free or u7.Owns() then
                            pick(v2);

                            return;
                        end;

                        lockPress(u24);
                    end
                });
                v25.Label.TextYAlignment = Enum.TextYAlignment.Bottom;
                local Label3 = v25.Label;
                local Label4 = v25.Label;
                local UDim2_new_ret2 = UDim2.new(1, 0, 1, -3);
                local UDim2_fromOffset_ret2 = UDim2.fromOffset(0, 0);
                Label3.Size = UDim2_new_ret2;
                Label4.Position = UDim2_fromOffset_ret2;
                Kit.scaleDown(v25.Label, 11);
                u24.Button = v25;
                u24.Art = new("ImageLabel", {
                    Name = "Art",
                    BackgroundTransparency = 1,
                    ZIndex = 27,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.new(0.5, 0, 0, 3),
                    Size = UDim2.fromOffset(38, 38),
                    Image = v2.Icon,
                    ScaleType = Enum.ScaleType.Fit,
                    Parent = v25
                });
                local v26 = Kit.lockIcon(v25, 15, 29, "AccentBright");
                local Vector2_new_ret = Vector2.new(1, 0);
                local UDim2_new_ret3 = UDim2.new(1, -3, 0, 4);
                v26.AnchorPoint = Vector2_new_ret;
                v26.Position = UDim2_new_ret3;
                u24.Lock = v26;
                local v27 = u7.Price(v2);

                if v27 then
                    local v28 = new("Frame", {
                        Name = "PriceTag",
                        BorderSizePixel = 0,
                        ZIndex = 31,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, 3, 0, -3),
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.fromOffset(0, 15),
                        Paint = {
                            BackgroundColor3 = "Panel"
                        },
                        Parent = v25
                    }, { Kit.corner(Theme.Radius.Pill), Kit.stroke("AccentBright", 1, 0), Kit.pad(0, 5, 0, 4) });
                    u24.Price = Kit.text({
                        Name = "Price",
                        Font = "BodyBold",
                        Size = 12,
                        Color = "AccentBright",
                        Z = 32,
                        Wrap = false,
                        Text = "♪ " .. v27,
                        Dim = UDim2.fromScale(0, 1),
                        Auto = Enum.AutomaticSize.X,
                        X = Enum.TextXAlignment.Center,
                        Parent = v28
                    });
                    u24.Price.AutoLocalize = false;
                end;

                u24.Edge = new("Frame", {
                    Name = "Equipped",
                    BackgroundTransparency = 1,
                    ZIndex = 30,
                    Size = UDim2.fromScale(1, 1),
                    Parent = v25
                }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("AccentBright", 2.5, 0) });
                local v29 = new("Frame", {
                    Name = "Tick",
                    BorderSizePixel = 0,
                    ZIndex = 30,
                    Size = UDim2.fromOffset(15, 15),
                    Position = UDim2.fromOffset(3, 3),
                    Paint = {
                        BackgroundColor3 = "AccentBright"
                    },
                    Parent = u24.Edge
                }, { Kit.corner(Theme.Radius.Pill) });
                Kit.text({
                    Name = "Mark",
                    Text = "✓",
                    Font = "BodyBold",
                    Size = 12,
                    Color = "OnGold",
                    Z = 31,
                    Wrap = false,
                    Dim = UDim2.fromScale(1, 1),
                    X = Enum.TextXAlignment.Center,
                    Parent = v29
                });
                table.insert(u8.Cells, u24);
            end;
        end;
    end;

    Kit.small(u11);

    function u8.Refresh() -- Line: 161
        -- upvalues: u7 (copy), u8 (copy), Throwables (ref)
        local v30 = u7.Look();
        local v31 = u7.Owns();

        for _, v in u8.Cells do
            local v32 = not (v.Def.Free or v31);
            local v33;

            if v31 then
                v33 = v30[v.Def.Side];
            else
                v33 = Throwables.Default[v.Def.Side];
            end;

            v.Edge.Visible = v33 == v.Def.Id;
            v.Lock.Visible = v32;
            v.Art.ImageTransparency = v32 and 0.15 or 0;
        end;
    end;

    local function lay(p34) -- Line: 173
        -- upvalues: Kit (copy), SMALL (copy), u8 (copy), u9 (copy), u11 (copy), u10 (copy)
        local v35 = (Kit.MinTouch or 0) > 0;
        local math_max_ret = math.max(36, Kit.MinTouch or 0);
        local v36 = v35 and 4 or 8;
        local v37 = v35 and 4 or 6;
        local v38 = v35 and 20 or 22;
        local v39 = math.max(13, Kit.smallFloor()) * 3.7;
        local v40 = math.ceil(v39) + 4;
        local math_max_ret2 = math.max(60, v40);
        local v41 = v35 and 55 or 62;
        local math_floor_ret = math.floor(((Kit.Base.X - 16) / SMALL - v36 * 2 - v38 - v37 * 4) / 5);
        local math_min_ret = math.min(math_max_ret2, math_floor_ret);
        local v42 = v36 * 2 + v38 + math_min_ret * 5 + v37 * 4;
        local v43 = v36 * 2 + v41 * 2 + v37;
        local v44 = p34.Mode == "Row" and true or p34.Mode == "Side";
        local v45 = v44 and 62 or math.floor(p34.W / SMALL + 0.5);
        local X = p34.X;
        local v46 = p34.Y + p34.H + 5;

        if p34.Beside then
            X = p34.X - 4 - v45 * SMALL;
            v46 = p34.Y + (p34.H - math_max_ret * SMALL) / 2;
        end;

        local v47 = p34.X - 6 - v42 * SMALL;
        local v48 = v46 + (math_max_ret - v43) * SMALL;
        u8.Over = v44 or (p34.Mode == "Grid" and true or v47 < 4);

        if u8.Over then
            if p34.Mode == "Row" then
                v47 = p34.X;
            else
                v47 = p34.X + p34.W - v42 * SMALL;
            end;

            v48 = p34.Y + (v44 and 0 or math.min(0, p34.H - v43 * SMALL));
        end;

        local math_min_ret2 = math.min(Kit.TopInset or 0, p34.Y);
        local math_max_ret3 = math.max(v48, math_min_ret2);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(v45, math_max_ret);
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(math.floor(X + 0.5), (math.floor(v46 + 0.5)));
        u9.Size = UDim2_fromOffset_ret2;
        u9.Position = UDim2_fromOffset_ret3;
        local UDim2_fromOffset_ret4 = UDim2.fromOffset(v42, v43);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_max_ret4 = math.max(4, v47);
        local v49 = UDim2_fromOffset(math.floor(math_max_ret4), (math.floor(math_max_ret3)));
        u11.Size = UDim2_fromOffset_ret4;
        u11.Position = v49;

        for _, v in u8.Cells do
            v.Button.Size = UDim2.fromOffset(math_min_ret, v41);
            v.Button.Position = UDim2.fromOffset(v36 + v38 + (v.Col - 1) * (math_min_ret + v37) + math_min_ret / 2, v36 + (v.Row - 1) * (v41 + v37) + v41 / 2);
            local v50 = v35 and 34 or 40;
            local Art = v.Art;
            local Art2 = v.Art;
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(v50, v50);
            local UDim2_new_ret2 = UDim2.new(0.5, 0, 0, v35 and 2 or 4);
            Art.Size = UDim2_fromOffset_ret5;
            Art2.Position = UDim2_new_ret2;
            Kit.minText(v.Button.Label, 13);

            if v.Price then
                Kit.minText(v.Price, 12);
                v.Price.Parent.Size = UDim2.fromOffset(0, v.Price.TextSize + 3);
            end;
        end;

        for i, v in u8.Marks do
            v.Position = UDim2.fromOffset(v36 + v38 / 2 - 1, v36 + (i - 1) * (v41 + v37) + v41 / 2);
        end;

        Kit.minText(u10.Label, 14);
        u8.TabBox = {
            X = X,
            Y = v46,
            W = v45 * SMALL,
            H = math_max_ret * SMALL
        };
    end;

    local function covered() -- Line: 217
        -- upvalues: u8 (copy), u5 (copy), Kit (copy)
        local TabBox = u8.TabBox;
        local Overlay = u5.Layers.Overlay;
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local AbsolutePosition = Overlay.AbsolutePosition;

        local function over(p51) -- Line: 221
            -- upvalues: AbsolutePosition (copy), math_max_ret (copy), TabBox (copy)
            if not (p51:IsA("GuiObject") and (p51.Visible and (p51.AbsoluteSize.Y >= 2 and p51.AbsoluteSize.X >= 2))) then
                return false;
            end;

            local v52 = (p51.AbsolutePosition - AbsolutePosition) / math_max_ret;
            local v53 = p51.AbsoluteSize / math_max_ret;
            local v54;

            if v52.X < TabBox.X + TabBox.W + 2 and (v52.X + v53.X > TabBox.X - 2 and v52.Y < TabBox.Y + TabBox.H + 2) then
                v54 = v52.Y + v53.Y > TabBox.Y - 2;
            else
                v54 = false;
            end;

            return v54;
        end;

        for _, v in { "HintCard", "SoloWords" } do
            local v55 = Overlay:FindFirstChild(v);

            if v55 and over(v55) then
                return true;
            end;
        end;

        for _, v in { "Banners", "SoloResults" } do
            local v56 = Overlay:FindFirstChild(v);

            for _, v2 in v56 and v56:GetChildren() or {} do
                if over(v2) then
                    return true;
                end;
            end;
        end;

        return false;
    end;

    local function showTab(p57) -- Line: 244
        -- upvalues: u9 (copy), GuiService (ref), u10 (copy), u7 (copy)
        if p57 == u9.Visible then
            return;
        end;

        if not p57 and GuiService.SelectedObject == u10 then
            GuiService.SelectedObject = u7.Home and u7.Home() or nil;
        end;

        u9.Visible = p57;
    end;

    function u8.Place(p58) -- Line: 254
        -- upvalues: Kit (copy), u8 (copy), lay (copy), covered (copy), u9 (copy), GuiService (ref), u10 (copy), u7 (copy)
        local table_concat_ret = table.concat({
            p58.Mode,
            math.floor(p58.X),
            math.floor(p58.Y),
            math.floor(p58.W),
            math.floor(p58.H),
            tostring(p58.Beside == true),
            Kit.MinTouch or 0,
            Kit.smallFloor(),
            Kit.TopInset or 0,
            (math.floor(Kit.Base.X))
        }, "|");

        if table_concat_ret ~= u8.Key then
            local Mode = p58.Mode;
            u8.Key = table_concat_ret;
            u8.Mode = Mode;
            lay(p58);
        end;

        u8.Front = p58.Front == true;
        local v59 = p58.Clear and (u8.IsOpen or not covered());
        u8.Shows = v59;

        if not u8.Shows then
            u8.ShutItself();
        end;

        local Shows = u8.Shows;

        if Shows ~= u9.Visible then
            if not Shows and GuiService.SelectedObject == u10 then
                GuiService.SelectedObject = u7.Home and u7.Home() or nil;
            end;

            u9.Visible = Shows;
        end;

        if u8.Shows then
            return u8.TabBox.Y + u8.TabBox.H;
        end;

        return nil;
    end;

    function u8.Hide() -- Line: 268
        -- upvalues: u8 (copy), u9 (copy), GuiService (ref), u10 (copy), u7 (copy)
        u8.Close(true);
        u8.Shows = false;

        if u9.Visible == false then
            return;
        end;

        if GuiService.SelectedObject == u10 then
            GuiService.SelectedObject = u7.Home and u7.Home() or nil;
        end;

        u9.Visible = false;
    end;

    function u8.ShutItself() -- Line: 275
        -- upvalues: u8 (copy), u16 (ref)
        if u8.IsOpen then
            u16 = os.clock();
            u8.Close();
        end;
    end;

    function u8.JustShut() -- Line: 281
        -- upvalues: u16 (ref)
        return os.clock() - u16 < 0.4;
    end;

    local function shut() -- Line: 286
        -- upvalues: u8 (copy), ContextActionService (ref), Kit (copy)
        for _, v in u8.Conns do
            v:Disconnect();
        end;

        table.clear(u8.Conns);
        ContextActionService:UnbindAction("JBS_ThrowPickerBack");
        Kit.overLanes("ThrowPick", false);
    end;

    function u8.Close(p60) -- Line: 294
        -- upvalues: u8 (copy), shut (copy), GuiService (ref), u11 (copy), u9 (copy), u10 (copy), u7 (copy), Kit (copy), u17 (copy), SMALL (copy)
        if not u8.IsOpen then
            return;
        end;

        u8.IsOpen = false;
        shut();
        local SelectedObject = GuiService.SelectedObject;

        if SelectedObject and SelectedObject:IsDescendantOf(u11) then
            local v61;

            if u9.Visible then
                v61 = u10;
            else
                v61 = u7.Home and u7.Home() or nil;
            end;

            GuiService.SelectedObject = v61;
        end;

        if p60 or Kit.Reduced() then
            u11.Visible = false;

            return;
        end;

        Kit.tween(u17, 0.1, {
            Scale = 0.9 * SMALL
        });
        task.delay(0.1, function() -- Line: 310
            -- upvalues: u8 (ref), u11 (ref)
            if not u8.IsOpen then
                u11.Visible = false;
            end;
        end);
    end;

    function u8.Open() -- Line: 316
        -- upvalues: u8 (copy), u9 (copy), u15 (ref), ContentProvider (ref), u11 (copy), u17 (copy), Kit (copy), SMALL (copy), Theme (copy), UserInputService (ref), u10 (copy), ContextActionService (ref), u6 (copy), GuiService (ref)
        if u8.IsOpen or not (u8.Key and u9.Visible) then
            return;
        end;

        u8.IsOpen = true;
        u15 = u15 + 1;

        if not u8.Loaded then
            u8.Loaded = true;
            task.spawn(function() -- Line: 324
                -- upvalues: u8 (ref), ContentProvider (ref)
                local v62 = {};

                for _, v in u8.Cells do
                    table.insert(v62, v.Art);
                end;

                pcall(ContentProvider.PreloadAsync, ContentProvider, v62);
            end);
        end;

        u8.Refresh();
        u11.Visible = true;
        local v63;

        if Kit.Reduced() then
            v63 = SMALL;
        else
            v63 = 0.88 * SMALL;
        end;

        u17.Scale = v63;
        Kit.tween(u17, Theme.Motion.Short, {
            Scale = SMALL
        }, Theme.Motion.EaseBack);
        Kit.overLanes("ThrowPick", u8.Mode == "Side" and true or u8.Front == true);
        table.insert(u8.Conns, UserInputService.InputBegan:Connect(function(p64) -- Line: 340
            -- upvalues: Kit (ref), u11 (ref), u10 (ref), u8 (ref)
            local UserInputType = p64.UserInputType;

            if (UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch) and (Kit.isOutside(u11, p64.Position) and Kit.isOutside(u10, p64.Position)) then
                u8.Close();
            end;
        end));
        ContextActionService:BindActionAtPriority("JBS_ThrowPickerBack", function(p65, p66, p67) -- Line: 346
            -- upvalues: u6 (ref), u8 (ref)
            if u6.Input and (u6.Input.IsLaneKey and u6.Input:IsLaneKey(p67.KeyCode)) then
                return Enum.ContextActionResult.Pass;
            end;

            if p66 == Enum.UserInputState.Begin then
                u8.Close();
            end;

            return Enum.ContextActionResult.Sink;
        end, false, Enum.ContextActionPriority.High.Value + 1, Enum.KeyCode.ButtonB);

        if u6.Input and (u6.Input.DeviceKind and u6.Input:DeviceKind() == "Gamepad") then
            for _, v in u8.Cells do
                if v.Edge.Visible then
                    GuiService.SelectedObject = v.Button;

                    return;
                end;
            end;
        end;
    end;

    State.PassesChanged:Connect(function() -- Line: 365
        -- upvalues: u8 (copy), u12 (ref), u7 (copy), u13 (ref), pick (copy)
        u8.Refresh();

        if u12 and u7.Owns() then
            local v68 = u12;
            u12 = nil;

            if os.clock() - u13 < 300 then
                task.defer(pick, v68);
            end;
        end;
    end);
    State.ProfileChanged:Connect(u8.Refresh);

    function u8.DevState() -- Line: 376
        -- upvalues: u9 (copy), u8 (copy), u12 (ref), u10 (copy), u11 (copy)
        return {
            Tab = u9.Visible,
            Open = u8.IsOpen,
            Mode = u8.Mode,
            Want = u12 and u12.Id or nil,
            TabAt = {
                u10.AbsolutePosition.X,
                u10.AbsolutePosition.Y,
                u10.AbsoluteSize.X,
                u10.AbsoluteSize.Y
            },
            PanelAt = {
                u11.AbsolutePosition.X,
                u11.AbsolutePosition.Y,
                u11.AbsoluteSize.X,
                u11.AbsoluteSize.Y
            }
        };
    end;

    return u8;
end;

return v1;