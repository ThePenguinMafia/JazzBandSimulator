-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TextService = game:GetService("TextService");
local CollectionService = game:GetService("CollectionService");
local u1 = {};

local function scaleOf(p2) -- Line: 20
    local v3 = 1;

    while p2 and not p2:IsA("ScreenGui") do
        local v4 = p2:FindFirstChildOfClass("UIScale");

        if v4 and v4.Name ~= "PressScale" then
            v3 = v3 * v4.Scale;
        end;

        p2 = p2.Parent;
    end;

    return v3;
end;

local u5 = {
    Info = {
        Token = "PanelHi",
        Icon = "♪",
        Accent = "Accent"
    },
    Success = {
        Token = "Secondary",
        Icon = "✓",
        Accent = "AccentBright"
    },
    Reward = {
        Token = "Primary",
        Icon = "★",
        Accent = "AccentBright"
    },
    Error = {
        Token = "Danger",
        Icon = "!",
        Accent = "Text"
    },
    Show = {
        Token = "PanelHi",
        Icon = "♪",
        Accent = "AccentBright",
        Border = "AccentBright",
        Sound = "Open"
    }
};

local function esc(p6) -- Line: 41
    return tostring(p6 or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

function u1.Start(u7, u8) -- Line: 45
    -- upvalues: CollectionService (copy), u1 (copy), u5 (copy), GuiService (copy), TextService (copy), scaleOf (copy)
    local Kit = u7.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;

    local function strokeRoom(p9) -- Line: 54
        -- upvalues: Kit (copy)
        Kit.pad(2, 2, 2, 2).Parent = p9;
    end;

    local u10 = Kit.list(Enum.FillDirection.Vertical, 8, Enum.HorizontalAlignment.Right);
    local u11 = new("Frame", {
        Name = "Toasts",
        BackgroundTransparency = 1,
        ZIndex = 90,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 80),
        Size = UDim2.fromOffset(380, 400),
        Parent = u7.Layers.Toast
    }, { u10 });

    local function toastRoom() -- Line: 63
        -- upvalues: Kit (copy), u10 (copy), u11 (copy)
        Kit.room("Toasts", u10.AbsoluteContentSize.Y > 1, u11.AbsolutePosition.Y + u10.AbsoluteContentSize.Y);
    end;

    u10:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(toastRoom);
    u11:GetPropertyChangedSignal("AbsolutePosition"):Connect(toastRoom);
    local u12 = {
        HintCard = true,
        AfkBanner = true,
        Banners = true
    };

    local function cardsBottom(p13) -- Line: 73
        -- upvalues: Kit (copy), u7 (copy), u11 (copy), u12 (copy)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local Y = u7.Root.AbsolutePosition.Y;
        local X = (p13 or u11).AbsolutePosition.X;
        local u14 = Kit.TopInset + 8;

        local function consider(p15) -- Line: 78
            -- upvalues: X (copy), u14 (ref), Y (copy), math_max_ret (copy)
            if p15:IsA("GuiObject") and (p15.Visible and (p15.AbsoluteSize.Y > 1 and X < p15.AbsolutePosition.X + p15.AbsoluteSize.X)) then
                u14 = math.max(u14, (p15.AbsolutePosition.Y + p15.AbsoluteSize.Y - Y) / math_max_ret + 8);
            end;
        end;

        for _, v in { u7.Layers.Overlay, u7.Layers.Modal } do
            for _, child in v:GetChildren() do
                if u12[child.Name] and (child:IsA("GuiObject") and child.Visible) then
                    if child.Name == "Banners" then
                        for _, child2 in child:GetChildren() do
                            consider(child2);
                        end;
                    else
                        consider(child);
                    end;
                end;
            end;
        end;

        return u14;
    end;

    local function shown(p16) -- Line: 100
        -- upvalues: u7 (copy)
        while p16 and p16 ~= u7.Root do
            if p16:IsA("GuiObject") and not p16.Visible then
                return false;
            end;

            p16 = p16.Parent;
        end;

        return p16 == u7.Root;
    end;

    local function avoidRect() -- Line: 109
        -- upvalues: Kit (copy), u7 (copy), CollectionService (ref), shown (copy)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local AbsolutePosition = u7.Root.AbsolutePosition;
        local v17 = nil;
        local v18 = nil;

        for _, v in CollectionService:GetTagged("JBS_ToastAvoid") do
            if v:IsA("GuiObject") and (v.AbsoluteSize.Y > 1 and shown(v)) then
                v17 = math.min(v17 or (1 / 0), (v.AbsolutePosition.X - AbsolutePosition.X) / math_max_ret);
                v18 = math.max(v18 or 0, (v.AbsolutePosition.Y + v.AbsoluteSize.Y - AbsolutePosition.Y) / math_max_ret);
            end;
        end;

        return v17, v18;
    end;

    local function topWindow() -- Line: 124
        -- upvalues: u7 (copy), Kit (copy)
        local v19 = u7.Stack and u7.Stack[#u7.Stack];

        if not (v19 and (v19.Frame and v19.Frame.Visible)) then
            return nil;
        end;

        local Offset = v19.Frame.Size.X.Offset;
        local Offset2 = v19.Frame.Size.Y.Offset;
        local v20 = Kit.Base.X / 2;
        local v21 = Kit.Base.Y / 2 + Kit.TopInset / 2 - Offset2 / 2;

        return {
            Left = v20 - Offset / 2,
            Right = v20 + Offset / 2,
            Top = v21,
            Bottom = v21 + Offset2,
            BodyTop = v21 + (not v19.Body and 98 or v19.Body.Position.Y.Offset)
        };
    end;

    local function trim(p22, p23) -- Line: 135
        -- upvalues: Kit (copy), u11 (copy)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local v24 = p23 or Kit.Base.Y - 110;
        local v25 = {};

        for _, child in u11:GetChildren() do
            if child:IsA("GuiObject") and (child.Name == "Toast" or child.Name == "Reward") then
                table.insert(v25, child);
            end;
        end;

        table.sort(v25, function(p26, p27) -- Line: 145
            return p26.LayoutOrder < p27.LayoutOrder;
        end);

        for _, child in u11:GetChildren() do
            if (child.Name == "Status" or child.Name == "Award") and (child:IsA("GuiObject") and child.Visible) then
                p22 = p22 + (child.AbsoluteSize.Y / math_max_ret + 8);
            end;
        end;

        for i, v in v25 do
            p22 = p22 + (v.AbsoluteSize.Y / math_max_ret + 8);

            if i > 1 and v24 < p22 then
                v:Destroy();
            end;
        end;
    end;

    local u28 = {};
    local u29 = "Top";

    local function pillish(p30) -- Line: 181
        return p30 == "Pill" and true or p30 == "Lanes";
    end;

    local u31 = nil;

    local function cardsHeight(p32) -- Line: 186
        -- upvalues: Kit (copy), u11 (copy)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local v33 = 0;

        for _, child in u11:GetChildren() do
            if (child.Name == "Status" or p32 and child.Name == "Award") and (child:IsA("GuiObject") and child.Visible) then
                v33 = v33 + (child.AbsoluteSize.Y / math_max_ret + 8);
            end;
        end;

        return v33;
    end;

    local function awardUp() -- Line: 195
        -- upvalues: u11 (copy)
        for _, child in u11:GetChildren() do
            if child.Name == "Award" and (child:IsA("GuiObject") and child.Visible) then
                return true;
            end;
        end;

        return false;
    end;

    local function laneInvite() -- Line: 205
        -- upvalues: u11 (copy)
        local v34 = nil;

        for _, child in u11:GetChildren() do
            if child.Name == "Invite" and (child:IsA("GuiObject") and ((child:GetAttribute("Seen") or 0) < 10 and (v34 == nil or child.LayoutOrder < v34.LayoutOrder))) then
                v34 = child;
            end;
        end;

        return v34;
    end;

    local function held() -- Line: 214
        -- upvalues: u7 (copy), u29 (ref), Kit (copy), laneInvite (copy), awardUp (copy), u11 (copy), cardsHeight (copy)
        if os.clock() < (u7.HoldToastsUntil or 0) then
            return true;
        end;

        if u29 == "Lanes" then
            return not Kit.noticeTurn("Toasts") or laneInvite() ~= nil;
        end;

        if u29 ~= "Pill" and (awardUp() and u11.Position.Y.Offset + cardsHeight(true) + 72 > Kit.Base.Y - 110) then
            return true;
        end;

        if u29 ~= "Pill" or not u7.HoldPillWhile then
            return false;
        end;

        local success, result = pcall(u7.HoldPillWhile);

        if success then
            success = result == true;
        end;

        return success;
    end;

    local u35 = {};

    local function isToast(p36) -- Line: 234
        local v37 = p36:IsA("GuiObject") and (p36.Name == "Toast" and true or p36.Name == "Reward");

        return v37;
    end;

    local function liveToasts() -- Line: 237
        -- upvalues: u11 (copy)
        local v38 = 0;

        for _, child in u11:GetChildren() do
            local v39 = child:IsA("GuiObject") and (child.Name == "Toast" and true or child.Name == "Reward");

            if v39 and not child:GetAttribute("Leaving") then
                v38 = v38 + 1;
            end;
        end;

        return v38;
    end;

    local function setPlacement(p40) -- Line: 246
        -- upvalues: u29 (ref), u11 (copy), u1 (ref), u28 (ref), u35 (copy), u31 (ref)
        if p40 == u29 then
            return;
        end;

        local v41 = u29;
        u29 = p40;
        u11:SetAttribute("Placement", p40);

        for _, child in u11:GetChildren() do
            if child.Name == "Award" and child:IsA("GuiObject") and (p40 == "Pill" or p40 == "Lanes") then
                child.Visible = false;
            end;

            if child:IsA("GuiObject") and (child.Name == "Prompt" or child.Name == "Invite") then
                child.Visible = p40 ~= "Pill" and p40 ~= "Lanes";

                if child.Visible and child:GetAttribute("OnShow") then
                    child:SetAttribute("OnShow", nil);
                    local Attribute = child:GetAttribute("OnShowId");

                    if Attribute and u1._onShow[Attribute] then
                        task.spawn(u1._onShow[Attribute]);
                        u1._onShow[Attribute] = nil;
                    end;
                end;
            end;
        end;

        if not (p40 ~= "Pill" and p40 ~= "Lanes" or (v41 == "Pill" or v41 == "Lanes")) then
            local v42 = {};

            for _, child in u11:GetChildren() do
                local v43 = child:IsA("GuiObject") and (child.Name == "Toast" and true or child.Name == "Reward");

                if v43 and child:GetAttribute("Text") then
                    table.insert(v42, child);
                end;
            end;

            table.sort(v42, function(p44, p45) -- Line: 278
                return p44.LayoutOrder < p45.LayoutOrder;
            end);

            for i = #v42, 1, -1 do
                local v46 = v42[i];
                local v47 = {
                    Kind = "Toast",
                    Text = v46:GetAttribute("Text"),
                    Style = v46:GetAttribute("Style"),
                    Born = v46:GetAttribute("Born") or os.clock()
                };
                table.insert(u28, 1, v47);
                v46:Destroy();
                local _ = i;
            end;

            for _, child in u11:GetChildren() do
                if child.Name == "Reward" and (u35[child] and not child:GetAttribute("Leaving")) then
                    local v48 = {
                        Kind = "Celebrate",
                        Opts = u35[child],
                        Born = child:GetAttribute("Born") or os.clock()
                    };
                    table.insert(u28, 1, v48);
                    child:Destroy();
                end;
            end;
        end;

        task.defer(u31);
    end;

    u1._onShow = {};

    function u1.CardOpen() -- Line: 301
        -- upvalues: u11 (copy)
        for _, child in u11:GetChildren() do
            if child:IsA("GuiObject") and (child.Name == "Prompt" or (child.Name == "Reward" or child.Name == "Award")) and (child.Visible and not child:GetAttribute("Leaving")) then
                return true;
            end;
        end;

        return false;
    end;

    local u49 = {
        ThrowBar = true,
        ThrowPicker = true,
        ThrowSkins = true,
        ThrowNote = true,
        SoloResults = true
    };

    local function statusCovers(p50, p51, p52, p53) -- Line: 316
        -- upvalues: Kit (copy), u7 (copy), u49 (copy)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local AbsolutePosition = u7.Root.AbsolutePosition;
        local v54 = p51 or 272;
        local v55 = p52 or 56;

        for _, child in u7.Layers.Overlay:GetChildren() do
            if (u49[child.Name] or child.Name == p53) and (child:IsA("GuiObject") and (child.Visible and child.AbsoluteSize.Y > 1)) then
                local v56 = (child.AbsolutePosition.X - AbsolutePosition.X) / math_max_ret;
                local v57 = (child.AbsolutePosition.Y - AbsolutePosition.Y) / math_max_ret;

                if v56 + child.AbsoluteSize.X / math_max_ret > Kit.Base.X - 12 - v54 and (v56 < Kit.Base.X - 12 and (p50 < v57 + child.AbsoluteSize.Y / math_max_ret and v57 < p50 + v55)) then
                    return true;
                end;
            end;
        end;

        return false;
    end;

    local u58 = new("Frame", {
        Name = "StatusHost",
        BackgroundTransparency = 1,
        ZIndex = 90,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 80),
        Size = UDim2.fromOffset(272, 100),
        Parent = u7.Layers.Toast
    }, { Kit.list(Enum.FillDirection.Vertical, 8, Enum.HorizontalAlignment.Right) });

    local function showStatus(p59, p60, p61) -- Line: 334
        -- upvalues: cardsBottom (copy), u58 (copy), Kit (copy), statusCovers (copy), u11 (copy), u7 (copy), held (copy), u29 (ref), liveToasts (copy), u28 (ref)
        if p60 then
            p61 = cardsBottom(u58);
            u58.Position = UDim2.new(1, -12, 0, p61);
        end;

        local v62 = Kit.laneColumns();
        local v63 = p61 ~= nil and statusCovers(p61);

        if not v63 then
            if v62 == nil then
                v63 = false;
            else
                v63 = v62.Right.W < 276;
            end;
        end;

        for _, v in { u11, u58 } do
            for _, child in v:GetChildren() do
                if child.Name == "Status" and (child:IsA("GuiObject") and not child:GetAttribute("Leaving")) then
                    if p60 then
                        local v64 = not v63 and os.clock() >= (u7.HoldToastsUntil or 0);
                        child.Visible = v64;
                    else
                        local v65 = p59 and not (v63 or held());

                        if v65 then
                            if u29 == "Pill" then
                                if liveToasts() == 0 then
                                    v65 = #u28 == 0;
                                else
                                    v65 = false;
                                end;
                            else
                                v65 = true;
                            end;
                        end;

                        child.Visible = v65;
                    end;

                    local v66;

                    if p60 then
                        v66 = u58;
                    else
                        v66 = u11;
                    end;

                    child.Parent = v66;
                end;
            end;
        end;
    end;

    local function thinInvite(p67, p68, p69) -- Line: 355
        -- upvalues: Kit (copy)
        if p67:GetAttribute("Thin") == true == p68 then
            return;
        end;

        p67:SetAttribute("Thin", p68);
        local Card = p67:FindFirstChild("Card");

        if not Card then
            return;
        end;

        Card.BackgroundTransparency = not p68 and 0 or Kit.NoticeBand.PANEL;

        for _, descendant in Card:GetDescendants() do
            if descendant.Name == "Title" or descendant.Name == "Timer" then
                descendant.Visible = not p68;
            elseif descendant.Name == "Text" and descendant:IsA("TextLabel") then
                Kit.outlined(descendant, p68);
                local v70;

                if p68 then
                    v70 = Enum.TextTruncate.AtEnd;
                else
                    v70 = Enum.TextTruncate.None;
                end;

                descendant.TextTruncate = v70;
                local math_ceil_ret = math.ceil(descendant.TextSize * 1.25);
                local v71 = ((p69 or 0) - 20 - 6 - math.max(48, Kit.MinTouch or 0)) / math_ceil_ret;
                local math_floor_ret = math.floor(v71);
                local math_clamp_ret = math.clamp(math_floor_ret, 1, 3);
                local v72 = descendant:FindFirstChildOfClass("UISizeConstraint") or Kit.sizeLimit();
                v72.MaxSize = Vector2.new((1 / 0), not p68 and (1 / 0) or math_clamp_ret * math_ceil_ret);
                v72.Parent = descendant;
            elseif descendant:IsA("GuiButton") then
                local v73;

                if p68 then
                    v73 = Kit.NoticeBand.BUTTON;
                else
                    v73 = nil;
                end;

                Kit.seeThrough(descendant, v73);
            end;
        end;
    end;

    local function seenInvite(p74, p75) -- Line: 382
        -- upvalues: Kit (copy)
        local Attribute = p74:GetAttribute("SeenAt");
        local os_clock_ret = os.clock();

        if Attribute then
            p74:SetAttribute("Seen", Kit.NoticeBand.Seen(p74:GetAttribute("Seen"), Attribute, os_clock_ret));
        end;

        if Attribute or p75 then
            if not p75 then
                os_clock_ret = nil;
            end;

            p74:SetAttribute("SeenAt", os_clock_ret);
        end;
    end;

    local function lanesTurn() -- Line: 393
        -- upvalues: u29 (ref), Kit (copy), u11 (copy), seenInvite (copy), thinInvite (copy), laneInvite (copy), u28 (ref)
        local v76;

        if u29 == "Lanes" then
            v76 = Kit.noticeBand();
        else
            v76 = nil;
        end;

        if not v76 then
            u11.Visible = true;

            for _, child in u11:GetChildren() do
                if child.Name == "Invite" and child:IsA("GuiObject") then
                    seenInvite(child, false);
                    thinInvite(child, false);
                end;
            end;

            return;
        end;

        local v77 = Kit.noticeTurn("Toasts");

        for _, child in u11:GetChildren() do
            if child.Name == "Invite" and child:IsA("GuiObject") then
                seenInvite(child, false);
            end;
        end;

        local v78;

        if v77 then
            v78 = laneInvite();
        else
            v78 = nil;
        end;

        for _, child in u11:GetChildren() do
            if child.Name == "Invite" and child:IsA("GuiObject") then
                if child == v78 then
                    seenInvite(child, true);
                end;

                thinInvite(child, true, v76.Max);
                child.Visible = child == v78;
            else
                local v79 = child:IsA("GuiObject") and (child.Name == "Toast" and true or child.Name == "Reward");

                if v79 and (child:GetAttribute("Text") and not (child:GetAttribute("Leaving") or v77 and not v78)) then
                    local v80 = {
                        Kind = "Toast",
                        Text = child:GetAttribute("Text"),
                        Style = child:GetAttribute("Style"),
                        Born = child:GetAttribute("Born") or os.clock()
                    };
                    table.insert(u28, 1, v80);
                    child:Destroy();
                end;
            end;
        end;

        u11.Visible = v77;
    end;

    local function fit() -- Line: 426
        -- upvalues: Kit (copy), topWindow (copy), u11 (copy), u10 (copy), setPlacement (copy), lanesTurn (copy), showStatus (copy), u7 (copy), avoidRect (copy), cardsBottom (copy), trim (copy)
        local math_min_ret = math.min(380, Kit.Base.X - 24);
        local v81 = Kit.laneColumns();

        if v81 then
            math_min_ret = math.min(math_min_ret, v81.Right.W - 4);
        end;

        local v82 = topWindow();
        local v83;

        if v82 then
            v83 = nil;
        else
            v83 = Kit.noticeBand();
        end;

        if v83 then
            u11.AnchorPoint = Vector2.new(0.5, 0);
            u11.Position = UDim2.fromOffset(math.floor(v83.X + v83.W / 2), (math.floor(v83.Y)));
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_min_ret2 = math.min(v83.W, 420);
            u11.Size = UDim2_fromOffset(math.floor(math_min_ret2), 48);
            u10.HorizontalAlignment = Enum.HorizontalAlignment.Center;
            u10.VerticalAlignment = Enum.VerticalAlignment.Top;
            u11:SetAttribute("PillHeight", 48);
            setPlacement("Lanes");
            lanesTurn();
            showStatus(false, false);

            return;
        end;

        if v82 and Kit.Base.X - v82.Right - 12 < math_min_ret + 12 then
            local math_min_ret2 = math.min(560, Kit.Base.X - 24);
            local v84 = Kit.TopInset + 4;
            local v85 = v82.Top - 6 - v84;
            local v86 = Kit.touchZone(u7.Root);
            local v87 = Kit.Base.Y - (not v86 and 0 or v86.Top) - 8 - (v82.Bottom + 6);
            local v88 = 56;

            for _, child in u11:GetChildren() do
                local v89 = child:IsA("GuiObject") and (child.Name == "Toast" and true or child.Name == "Reward");

                if v89 and (not child:GetAttribute("Leaving") and child:GetAttribute("Need")) then
                    v88 = math.max(v88, child:GetAttribute("Need"));
                end;
            end;

            local v90 = v88 <= v85 and true or v88 <= v87;

            if v88 <= v85 then
                local math_max_ret = math.max(64, v88);
                local math_floor_ret = math.floor(v85);
                v88 = math.min(math_max_ret, math_floor_ret);
            elseif v88 <= v87 then
                v84 = v82.Bottom + 6;
                local math_max_ret = math.max(64, v88);
                local math_floor_ret = math.floor(v87);
                v88 = math.min(math_max_ret, math_floor_ret);
            else
                v84 = v82.BodyTop + 6;
                math_min_ret2 = math.min(math_min_ret2, v82.Right - v82.Left - 48);
            end;

            u11.AnchorPoint = Vector2.new(0.5, 0);
            u11.Position = UDim2.new(0.5, 0, 0, v84);
            u11.Size = UDim2.fromOffset(math_min_ret2, v88);

            for _, child in u11:GetChildren() do
                local v91 = child:IsA("GuiObject") and (child.Name == "Toast" and true or child.Name == "Reward");

                if v91 and child:GetAttribute("PillMin") then
                    child:SetAttribute("PillMin", v88);

                    if child.Size.Y.Offset < v88 then
                        child.Size = UDim2.new(1, 0, 0, v88);
                    end;
                end;
            end;

            u10.HorizontalAlignment = Enum.HorizontalAlignment.Center;
            u10.VerticalAlignment = Enum.VerticalAlignment.Top;
            u11:SetAttribute("PillHeight", v88);
            setPlacement("Pill");
            lanesTurn();
            showStatus(v90, Kit.Base.X - v82.Right - 12 >= 284);

            return;
        end;

        local v92 = -12;
        local v93, v94 = avoidRect();
        local v95 = cardsBottom();

        if Kit.bandStacks() then
            local math_max_ret = math.max(Kit.Scale or 1, 0.01);

            for _, v in { "Throw", "Coach", "Words", "SoloCard" } do
                local v96 = Kit.roomBottom(v);

                if v96 then
                    v95 = math.max(v95, (v96 - u7.Root.AbsolutePosition.Y) / math_max_ret + 8);
                end;
            end;
        end;

        local v97 = nil;

        if v93 then
            if Kit.Narrow then
                v92 = v93 - 8 - Kit.Base.X;
                math_min_ret = math.min(math_min_ret, v93 - 8 - 12);
                v97 = v94 + 8;
            else
                v95 = math.max(v95, v94 + 8);
            end;
        end;

        u11:SetAttribute("Slim", math_min_ret < 340);
        u11.AnchorPoint = Vector2.new(1, 0);
        u11.Size = UDim2.fromOffset(math_min_ret, 400);
        u10.HorizontalAlignment = Enum.HorizontalAlignment.Right;
        u10.VerticalAlignment = Enum.VerticalAlignment.Top;
        setPlacement(v82 and "Beside" or "Top");
        lanesTurn();
        u11.Position = UDim2.new(1, v92, 0, v95);
        showStatus(v97 == nil, false, v95);
        local v98 = Kit.Narrow and Kit.lanesOldTop();
        local v99;

        if v98 then
            v99 = (v98 - u7.Root.AbsolutePosition.Y) / math.max(Kit.Scale or 1, 0.01) - 8;

            if v97 then
                v99 = math.min(v97, v99);
            end;
        else
            v99 = v97;
        end;

        trim(v95, v99);
    end;

    table.insert(u7.StackListeners, function() -- Line: 546
        -- upvalues: fit (copy)
        task.defer(fit);
    end);
    Kit.Resized:Connect(fit);
    Kit.LanesChanged:Connect(fit);
    Kit.RoomChanged:Connect(function() -- Line: 551
        -- upvalues: u29 (ref), lanesTurn (copy)
        if u29 == "Lanes" then
            lanesTurn();
        end;
    end);
    fit();
    task.spawn(function() -- Line: 558
        -- upvalues: u11 (copy), u58 (copy), u28 (ref), fit (copy), u31 (ref)
        while u11.Parent do
            task.wait(0.25);

            if #u11:GetChildren() > 1 or (#u58:GetChildren() > 1 or #u28 > 0) then
                fit();
                u31();
            end;
        end;
    end);
    local u100 = 0;

    local function leave(u101, p102) -- Line: 570
        -- upvalues: Theme (copy), Kit (copy)
        if not u101.Parent or u101:GetAttribute("Leaving") then
            return;
        end;

        u101:SetAttribute("Leaving", true);
        local Close = Theme.Motion.Close;

        if u101:IsA("CanvasGroup") then
            Kit.tween(u101, Close, {
                GroupTransparency = 1
            }, Theme.Motion.EaseOut, Enum.EasingDirection.In);
        end;

        if p102 then
            Kit.tween(p102, Close, {
                Position = UDim2.fromOffset(60, 0)
            }, Theme.Motion.EaseOut, Enum.EasingDirection.In);
        end;

        task.delay(Close + 0.02, function() -- Line: 582
            -- upvalues: u101 (copy)
            u101:Destroy();
        end);
    end;

    u1.Leave = leave;

    local function create(u103, p104, p105) -- Line: 588
        -- upvalues: u5 (ref), u29 (ref), u100 (ref), new (copy), u11 (copy), Kit (copy), Theme (copy), fit (copy), u31 (ref), leave (copy)
        local v106 = u5[p104 or "Info"] or u5.Info;
        local v107 = u29;
        u100 = u100 + 1;
        local u108 = new("CanvasGroup", {
            Name = "Toast",
            BackgroundTransparency = 1,
            ZIndex = 90,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = -u100,
            Parent = u11
        });
        Kit.pad(2, 2, 2, 2).Parent = u108;
        u108:SetAttribute("Text", u103);
        u108:SetAttribute("Style", p104);
        u108:SetAttribute("Born", p105 or os.clock());
        local u109 = Kit.panel({
            Name = "Card",
            Z = 90,
            StrokeTransparency = 0.3,
            Size = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            Color = v106.Token,
            Radius = Theme.Radius.Medium,
            Parent = u108
        });
        local v110 = v106.Border and u109:FindFirstChildOfClass("UIStroke");

        if v110 then
            Kit.paint(v110, "Color", v106.Border);
            v110.Thickness = 2;
            v110.Transparency = 0;
        end;

        local v111 = new("Frame", {
            BorderSizePixel = 0,
            Rotation = 45,
            ZIndex = 91,
            Size = UDim2.fromOffset(30, 30),
            Position = UDim2.fromOffset(4, 2),
            Paint = {
                BackgroundColor3 = "Panel"
            },
            Parent = u109
        }, { Kit.stroke(v106.Accent, 1.5, 0) });
        Kit.text({
            Font = "BodyBold",
            Size = 16,
            Z = 92,
            Text = v106.Icon,
            Dim = UDim2.fromScale(1, 1),
            X = Enum.TextXAlignment.Center,
            Color = v106.Accent,
            Parent = v111
        }).Rotation = -45;

        if v107 == "Pill" and true or v107 == "Lanes" then
            local u112 = u11:GetAttribute("PillHeight") or 56;
            u109.AutomaticSize = Enum.AutomaticSize.None;
            u109.Size = UDim2.fromScale(1, 1);
            u108.AutomaticSize = Enum.AutomaticSize.None;
            u108.Size = UDim2.new(1, 0, 0, u112);
            u108:SetAttribute("PillMin", u112);
            Kit.pad(6, 14, 6, 14).Parent = u109;
            v111.AnchorPoint = Vector2.new(0, 0.5);
            v111.Position = UDim2.new(0, 4, 0.5, 0);
            local u113 = Kit.text({
                Name = "Text",
                Size = 16,
                Font = "BodyMedium",
                Z = 91,
                Text = u103,
                Dim = UDim2.new(1, -48, 1, 0),
                Pos = UDim2.fromOffset(48, 0),
                Parent = u109
            });
            u113.TextWrapped = true;
            u113.TextYAlignment = Enum.TextYAlignment.Center;

            if u29 == "Lanes" then
                u109.BackgroundTransparency = Kit.NoticeBand.PANEL;
                Kit.outlined(u113, true);
            end;

            local function grow() -- Line: 633
                -- upvalues: u108 (copy), u11 (ref), Kit (ref), u103 (copy), u113 (copy), fit (ref), u112 (copy)
                if not u108.Parent or u108:GetAttribute("Leaving") then
                    return;
                end;

                local v114 = u11.Size.X.Offset - 4 - 28 - 48;

                if v114 < 20 then
                    return;
                end;

                local v115 = Kit.measure(u103, u113.FontFace, u113.TextSize, v114 - 2);

                if not u108.Parent then
                    return;
                end;

                local math_ceil_ret = math.ceil(v115.Y + 12 + 4 + 4);

                if u108:GetAttribute("Need") ~= math_ceil_ret then
                    u108:SetAttribute("Need", math_ceil_ret);
                    fit();
                end;

                local v116 = u108:GetAttribute("PillMin") or u112;
                local math_max_ret = math.max(v116, math_ceil_ret);

                if math.abs(math_max_ret - u108.Size.Y.Offset) >= 1 then
                    u108.Size = UDim2.new(1, 0, 0, math_max_ret);
                end;
            end;

            local u117 = u11:GetPropertyChangedSignal("Size"):Connect(grow);
            u108.Destroying:Connect(function() -- Line: 656
                -- upvalues: u117 (copy)
                u117:Disconnect();
            end);
            u113:GetPropertyChangedSignal("TextSize"):Connect(grow);
            task.spawn(grow);
        else
            Kit.pad(12, 14, 12, 14).Parent = u109;
            Kit.text({
                Name = "Text",
                Size = 16,
                Font = "BodyMedium",
                Z = 91,
                Text = u103,
                Dim = UDim2.new(1, -48, 0, 0),
                Pos = UDim2.fromOffset(48, 0),
                Auto = Enum.AutomaticSize.Y,
                Parent = u109
            });
        end;

        local v118 = new("UIScale", {
            Scale = 0.9,
            Parent = u108
        });
        u109.Position = UDim2.fromOffset(40, 0);
        Kit.tween(u109, Theme.Motion.Toast, {
            Position = UDim2.fromOffset(0, 0)
        }, Theme.Motion.EaseBack);
        Kit.tween(v118, Theme.Motion.Toast, {
            Scale = 1
        });
        Kit.sound(p104 == "Error" and "Miss" or (p104 == "Reward" and "LevelUp" or (v106.Sound or "Tick")));
        u108.Destroying:Connect(function() -- Line: 670
            -- upvalues: u31 (ref)
            task.defer(u31);
        end);
        task.delay(#u103 > 80 and 6 or 4, function() -- Line: 673
            -- upvalues: leave (ref), u108 (copy), u109 (copy)
            leave(u108, u109);
        end);
        local v119 = {};

        for _, child in u11:GetChildren() do
            local v120 = child:IsA("GuiObject") and (child.Name == "Toast" and true or child.Name == "Reward");

            if v120 then
                table.insert(v119, child);
            end;
        end;

        if #v119 > 5 then
            table.sort(v119, function(p121, p122) -- Line: 684
                return p121.LayoutOrder > p122.LayoutOrder;
            end);
            v119[1]:Destroy();
        end;

        task.defer(fit);
    end;

    local u123 = nil;

    local function compactReward(p124, p125) -- Line: 694
        -- upvalues: Kit (copy), create (copy)
        local v126 = p124 or {};
        local v127 = not v126.Amount and "" or string.format("  +%s ♪", Kit.Format.Number(v126.Amount));
        create((v126.Title or "Reward") .. v127, "Reward", p125);
    end;

    u31 = function() -- Line: 699, Name: pump
        -- upvalues: u28 (ref), held (copy), u29 (ref), liveToasts (copy), compactReward (copy), create (copy), u11 (copy), u123 (ref)
        if #u28 == 0 or held() then
            return;
        end;

        local os_clock_ret = os.clock();

        for i = #u28, 1, -1 do
            local v128;

            if os_clock_ret - (u28[i].Born or os_clock_ret) > 20 then
                table.remove(u28, i);
                v128 = i;
            else
                v128 = i;
            end;
        end;

        local v129 = u29;

        if v129 ~= "Pill" and v129 ~= "Lanes" then
            local v130 = u28;
            u28 = {};

            for i = #v130, 1, -1 do
                local v131 = v130[i];
                local v132;

                if v131.Kind == "Celebrate" and u11:GetAttribute("Slim") then
                    compactReward(v131.Opts, v131.Born);
                    v132 = i;
                elseif v131.Kind == "Celebrate" then
                    u123(v131.Opts);
                    v132 = i;
                else
                    create(v131.Text, v131.Style, v131.Born);
                    v132 = i;
                end;
            end;

            return;
        end;

        if liveToasts() > 0 or #u28 == 0 then
            return;
        end;

        local table_remove_ret = table.remove(u28, 1);

        if table_remove_ret.Kind == "Celebrate" then
            compactReward(table_remove_ret.Opts, table_remove_ret.Born);

            return;
        end;

        create(table_remove_ret.Text, table_remove_ret.Style, table_remove_ret.Born);
    end;

    function u1.Show(p133, p134) -- Line: 737
        -- upvalues: fit (copy), held (copy), u29 (ref), liveToasts (copy), u28 (ref), create (copy)
        fit();

        if not held() then
            local v135 = u29;

            if not ((v135 == "Pill" or v135 == "Lanes") and (liveToasts() > 0 or #u28 > 0)) then
                create(p133, p134);

                return;
            end;
        end;

        local v136 = {
            Kind = "Toast",
            Text = p133,
            Style = p134,
            Born = os.clock()
        };
        table.insert(u28, 1, v136);

        while #u28 > 6 do
            table.remove(u28);
        end;
    end;

    function u1.Pending() -- Line: 748
        -- upvalues: u28 (ref)
        return #u28;
    end;

    function u1.Busy() -- Line: 753
        -- upvalues: u28 (ref), u11 (copy)
        local v137 = #u28;

        for _, child in u11:GetChildren() do
            if child:IsA("GuiObject") then
                local v138 = child:IsA("GuiObject") and (child.Name == "Toast" and true or child.Name == "Reward");

                if (v138 or (child.Name == "Prompt" or (child.Name == "Invite" or child.Name == "Award"))) and (child.Visible and not child:GetAttribute("Leaving")) then
                    v137 = v137 + 1;
                end;
            end;
        end;

        return v137;
    end;

    local u139 = {};

    function u1.Prompt(p140) -- Line: 771
        -- upvalues: fit (copy), u100 (ref), u5 (ref), new (copy), u29 (ref), u11 (copy), Kit (copy), Theme (copy), u139 (copy), GuiService (ref), leave (copy), u8 (copy), u7 (copy), u1 (ref)
        local u141 = p140 or {};
        fit();
        u100 = u100 + 1;
        local v142 = u5[u141.Style or "Info"] or u5.Info;
        local v143 = {
            Name = "Prompt",
            BackgroundTransparency = 1,
            ZIndex = 90,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = -u100
        };
        local v144 = u29;
        v143.Visible = v144 ~= "Pill" and v144 ~= "Lanes";
        v143.Parent = u11;
        local u145 = new("CanvasGroup", v143);
        Kit.pad(2, 2, 2, 2).Parent = u145;
        local u146 = Kit.panel({
            Name = "Card",
            Color = "PanelLift",
            Z = 90,
            StrokeTransparency = 0,
            Size = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            Radius = Theme.Radius.Medium,
            Parent = u145
        });
        local v147 = u146:FindFirstChildOfClass("UIStroke");

        if v147 then
            Kit.paint(v147, "Color", v142.Accent == "Text" and "Danger" or "AccentBright");
            v147.Thickness = 2;
        end;

        Kit.pad(10, 12, 10, 12).Parent = u146;
        Kit.list(Enum.FillDirection.Vertical, 8).Parent = u146;
        local u148 = Kit.text({
            Name = "Text",
            Size = 16,
            Font = "BodyMedium",
            Rich = true,
            Order = 1,
            Z = 91,
            Text = u141.Text or "",
            Dim = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            Parent = u146
        });
        local math_max_ret = math.max(48, Kit.MinTouch or 0);
        local v149 = new("Frame", {
            Name = "Buttons",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            ZIndex = 91,
            Size = UDim2.new(1, 0, 0, math_max_ret),
            Parent = u146
        }, { Kit.list(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Right) });
        local u150 = {};
        local u151 = false;

        function u150.Close() -- Line: 795
            -- upvalues: u151 (ref), u139 (ref), u150 (copy), GuiService (ref), u145 (copy), leave (ref), u146 (copy), fit (ref)
            if u151 then
                return;
            end;

            u151 = true;
            local table_find_ret = table.find(u139, u150);

            if table_find_ret then
                table.remove(u139, table_find_ret);
            end;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u145) then
                GuiService.SelectedObject = nil;
            end;

            leave(u145, u146);
            task.defer(fit);
        end;

        function u150.SetText(p152) -- Line: 810
            -- upvalues: u148 (copy)
            u148.Text = p152;
        end;

        function u150.IsOpen() -- Line: 813
            -- upvalues: u151 (ref)
            return not u151;
        end;

        if u141.Cancel then
            local v153 = Kit.button({
                Name = "Cancel",
                Style = "Ghost",
                Order = 1,
                TextSize = 15,
                Z = 92,
                Text = u141.Cancel,
                Size = UDim2.new(0.42, -4, 1, 0),
                Parent = v149,

                OnClick = function() -- Line: 817, Name: OnClick
                    -- upvalues: u150 (copy), u141 (ref)
                    u150.Close();

                    if u141.OnCancel then
                        task.spawn(u141.OnCancel);
                    end;
                end
            });
            v153.Selectable = true;
            u150.CancelButton = v153;
        end;

        local u154 = Kit.button({
            Name = "Go",
            Style = "Gold",
            Order = 2,
            TextSize = 16,
            Z = 92,
            Sound = "Confirm",
            Text = u141.Button or "OK",
            Size = UDim2.new(u141.Cancel and 0.58 or 1, u141.Cancel and -4 or 0, 1, 0),
            Parent = v149,

            OnClick = function() -- Line: 826, Name: OnClick
                -- upvalues: u150 (copy), u141 (ref)
                u150.Close();

                if u141.OnClick then
                    task.spawn(u141.OnClick);
                end;
            end
        });
        u154.Selectable = true;
        u146.SelectionGroup = true;
        u150.Holder = u145;
        u150.Button = u154;
        table.insert(u139, u150);

        local function onScreen() -- Line: 838
            -- upvalues: u146 (copy), Kit (ref), Theme (ref), u8 (ref), GuiService (ref), u7 (ref), u154 (copy), u141 (ref), u151 (ref), u150 (copy)
            u146.Position = UDim2.fromOffset(40, 0);
            Kit.tween(u146, Theme.Motion.Toast, {
                Position = UDim2.fromOffset(0, 0)
            }, Theme.Motion.EaseBack);
            Kit.sound("Tick");

            if u8.Input and (u8.Input:DeviceKind() == "Gamepad" and (GuiService.SelectedObject == nil and (not u7.Playing and #u7.Stack == 0))) then
                GuiService.SelectedObject = u154;
            end;

            task.delay(u141.Seconds or 12, function() -- Line: 845
                -- upvalues: u151 (ref), u150 (ref), u141 (ref)
                if not u151 then
                    u150.Close();

                    if u141.OnTimeout then
                        task.spawn(u141.OnTimeout);
                    end;
                end;
            end);
        end;

        if u145.Visible then
            onScreen();
        else
            local u155 = tostring(u100);
            u1._onShow[u155] = onScreen;
            u145:SetAttribute("OnShow", true);
            u145:SetAttribute("OnShowId", u155);
            task.delay(30, function() -- Line: 862
                -- upvalues: u1 (ref), u155 (copy), u150 (copy)
                if u1._onShow[u155] then
                    u1._onShow[u155] = nil;
                    u150.Close();
                end;
            end);
        end;

        task.defer(fit);

        return u150;
    end;

    function u1.Celebrate(p156) -- Line: 880
        -- upvalues: fit (copy), held (copy), u29 (ref), liveToasts (copy), u28 (ref), u11 (copy), compactReward (copy), u123 (ref)
        local v157 = p156 or {};
        fit();

        if not held() then
            local v158 = u29;

            if not ((v158 == "Pill" or v158 == "Lanes") and (liveToasts() > 0 or #u28 > 0)) then
                local v159 = u29;

                if v159 == "Pill" and true or v159 == "Lanes" or u11:GetAttribute("Slim") then
                    compactReward(v157);

                    return;
                end;

                u123(v157);

                return;
            end;
        end;

        local v160 = {
            Kind = "Celebrate",
            Opts = v157,
            Born = os.clock()
        };
        table.insert(u28, 1, v160);
    end;

    u123 = function(p161) -- Line: 893, Name: createReward
        -- upvalues: u100 (ref), new (copy), u11 (copy), Kit (copy), u35 (copy), u31 (ref), Theme (copy), TextService (ref), scaleOf (ref), leave (copy), fit (copy)
        u100 = u100 + 1;
        local u162 = new("CanvasGroup", {
            Name = "Reward",
            BackgroundTransparency = 1,
            ZIndex = 90,
            Size = UDim2.new(1, 0, 0, 100),
            LayoutOrder = -u100,
            Parent = u11
        });
        Kit.pad(2, 2, 2, 2).Parent = u162;
        u35[u162] = p161;
        u162:SetAttribute("Born", os.clock());
        u162.Destroying:Connect(function() -- Line: 899
            -- upvalues: u35 (ref), u162 (copy), u31 (ref)
            u35[u162] = nil;
            task.defer(u31);
        end);
        local u163 = Kit.panel({
            Name = "Card",
            Color = "PanelLift",
            Z = 90,
            StrokeTransparency = 0,
            Size = UDim2.fromScale(1, 1),
            Radius = Theme.Radius.Medium,
            Parent = u162
        });
        local v164 = u163:FindFirstChildOfClass("UIStroke");

        if v164 then
            Kit.paint(v164, "Color", "AccentBright");
            v164.Thickness = 2;
        end;

        local u165 = new("Frame", {
            Name = "Burst",
            BackgroundTransparency = 1,
            ZIndex = 91,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(46, 48),
            Size = UDim2.fromOffset(88, 88),
            Parent = u163
        });

        for i = 0, 7 do
            new("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.7,
                ZIndex = 91,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(0, 3, 1, 0),
                Rotation = i * 22.5,
                Paint = {
                    BackgroundColor3 = "Gold"
                },
                Parent = u165
            });
            local _ = i;
        end;

        local v166 = new("Frame", {
            Name = "Medal",
            BorderSizePixel = 0,
            Rotation = 45,
            ZIndex = 92,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(46, 48),
            Size = UDim2.fromOffset(46, 46),
            Paint = {
                BackgroundColor3 = "Gold"
            },
            Parent = u163
        }, { Kit.stroke("AccentBright", 2, 0) });

        if Kit.isIcon(p161.Icon) then
            local v167 = Kit.icon(p161.Icon, v166, 28, 93, "OnGold");
            v167.AnchorPoint = Vector2.new(0.5, 0.5);
            v167.Position = UDim2.fromScale(0.5, 0.5);
            v167.Rotation = -45;
        else
            Kit.text({
                Font = "BodyBold",
                Size = 24,
                Color = "OnGold",
                Z = 93,
                Wrap = false,
                Text = p161.Icon or "♪",
                Dim = UDim2.fromScale(1, 1),
                X = Enum.TextXAlignment.Center,
                Parent = v166
            }).Rotation = -45;
        end;

        local u168 = Kit.text({
            Font = "Display",
            Size = 24,
            Color = "AccentBright",
            Z = 92,
            Wrap = false,
            Truncate = true,
            Text = string.upper(p161.Title or "Reward"),
            Dim = UDim2.new(1, -104, 0, 30),
            Pos = UDim2.fromOffset(90, 14),
            Parent = u163
        });
        task.defer(function() -- Line: 932
            -- upvalues: u168 (copy), Theme (ref), TextService (ref), scaleOf (ref), Kit (ref)
            local success, result = pcall(function() -- Line: 933
                -- upvalues: u168 (ref), Theme (ref), TextService (ref)
                local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                local Display = Theme.Font.Display;
                GetTextBoundsParams.Text = u168.Text;
                GetTextBoundsParams.Font = Display;
                GetTextBoundsParams.Size = 24;
                GetTextBoundsParams.Width = 100000;

                return TextService:GetTextBoundsAsync(GetTextBoundsParams).X;
            end);

            if not (success and u168.Parent) then
                return;
            end;

            if u168.AbsoluteSize.X <= 0 then
                task.wait();
            end;

            local X = u168.AbsoluteSize.X;
            local v169 = scaleOf(u168);
            local v170 = X / math.max(v169, 0.01);

            if v170 < result and v170 > 0 then
                local minText = Kit.minText;
                local math_floor_ret = math.floor(24 * v170 / result);
                minText(u168, (math.max(16, math_floor_ret)));
            end;
        end);
        local v171 = not p161.Amount and "" or string.format("+%s ♪ Jazz Cash", Kit.Format.Number(p161.Amount));
        Kit.text({
            Font = "MonoBold",
            Size = 18,
            Color = "Text",
            Z = 92,
            Wrap = false,
            Truncate = true,
            Text = v171,
            Dim = UDim2.new(1, -104, 0, 24),
            Pos = UDim2.fromOffset(90, 44),
            Parent = u163
        });
        Kit.text({
            Size = 15,
            Color = "TextDim",
            Z = 92,
            Wrap = false,
            Truncate = true,
            Text = p161.Text or "",
            Dim = UDim2.new(1, -104, 0, 20),
            Pos = UDim2.fromOffset(90, 68),
            Parent = u163
        });
        local u172 = new("UIScale", {
            Scale = 0.7,
            Parent = u162
        });

        if Kit.Reduced() then
            u172.Scale = 1;
        else
            Kit.tween(u172, Theme.Motion.CardFlip, {
                Scale = 1
            }, Theme.Motion.EaseBack);
            task.spawn(function() -- Line: 957
                -- upvalues: u165 (copy)
                while u165.Parent do
                    local v173 = u165;
                    v173.Rotation = v173.Rotation + 1;
                    task.wait(0.03333333333333333);
                end;
            end);
        end;

        Kit.sound("LevelUp");
        task.delay(6, function() -- Line: 965
            -- upvalues: u162 (copy), Kit (ref), u172 (copy), Theme (ref), leave (ref), u163 (copy)
            if u162.Parent then
                Kit.tween(u172, Theme.Motion.Close, {
                    Scale = 0.85
                }, Theme.Motion.EaseOut, Enum.EasingDirection.In);
                leave(u162, u163);
            end;
        end);
        task.defer(fit);
    end;

    function u1.Status(p174) -- Line: 979
        -- upvalues: u100 (ref), new (copy), u11 (copy), Kit (copy), u5 (ref), Theme (copy), fit (copy), leave (copy)
        u100 = u100 + 1;
        local u175 = new("CanvasGroup", {
            Name = "Status",
            BackgroundTransparency = 1,
            ZIndex = 90,
            Size = UDim2.fromOffset(272, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = -3000000 - u100,
            Parent = u11
        });
        Kit.pad(2, 2, 2, 2).Parent = u175;
        local u176 = Kit.panel({
            Name = "Card",
            Z = 90,
            StrokeTransparency = 0.3,
            Size = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            Color = u5.Info.Token,
            Radius = Theme.Radius.Medium,
            Parent = u175
        });
        Kit.pad(10, 14, 10, 14).Parent = u176;
        local v177 = new("Frame", {
            Name = "Icon",
            BackgroundTransparency = 1,
            ZIndex = 91,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromOffset(30, 30),
            Parent = u176
        });
        local v178 = new("Frame", {
            Name = "Row",
            BackgroundTransparency = 1,
            ZIndex = 91,
            Size = UDim2.new(1, -44, 0, 30),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = UDim2.fromOffset(44, 0),
            Parent = u176
        }, { Kit.list(Enum.FillDirection.Vertical, 0, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center) });
        local u179 = Kit.text({
            Name = "Text",
            Size = 16,
            Font = "BodyMedium",
            Z = 91,
            Text = p174,
            Dim = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            Parent = v178
        });
        local v180 = new("UIScale", {
            Scale = 0.9,
            Parent = u175
        });
        u176.Position = UDim2.fromOffset(40, 0);
        Kit.tween(u176, Theme.Motion.Toast, {
            Position = UDim2.fromOffset(0, 0)
        }, Theme.Motion.EaseBack);
        Kit.tween(v180, Theme.Motion.Toast, {
            Scale = 1
        });
        fit();

        return {
            Holder = u175,
            Card = u176,
            Icon = v177,

            SetText = function(p181) -- Line: 997, Name: SetText
                -- upvalues: u179 (copy)
                u179.Text = p181;
            end,

            Close = function() -- Line: 1000, Name: Close
                -- upvalues: leave (ref), u175 (copy), u176 (copy)
                leave(u175, u176);
            end
        };
    end;

    function u1.Award(u182, u183) -- Line: 1012
        -- upvalues: u100 (ref), new (copy), u11 (copy), fit (copy), u29 (ref), u7 (copy), cardsHeight (copy), Kit (copy), liveToasts (copy), statusCovers (copy), u8 (copy)
        u100 = u100 + 1;
        local u184 = new("Frame", {
            Name = "Award",
            BackgroundTransparency = 1,
            ZIndex = 90,
            Visible = false,
            Size = UDim2.fromOffset(u182, u183),
            LayoutOrder = -2000000 - u100,
            Parent = u11
        });

        return {
            Holder = u184,

            Fits = function() -- Line: 1015, Name: fits
                -- upvalues: fit (ref), u29 (ref), u7 (ref), u182 (copy), u11 (ref), cardsHeight (ref), Kit (ref), u183 (copy), u184 (copy), liveToasts (ref), statusCovers (ref), u8 (ref)
                fit();
                local v185 = u29;

                if v185 == "Pill" and true or v185 == "Lanes" or (os.clock() < (u7.HoldToastsUntil or 0) or u182 > u11.Size.X.Offset) then
                    return false;
                end;

                for _, child in u11:GetChildren() do
                    if child:IsA("GuiObject") and (child.Name == "Prompt" or (child.Name == "Invite" or child.Name == "Reward")) and (child.Visible and not child:GetAttribute("Leaving")) then
                        return false;
                    end;
                end;

                local v186 = u11.Position.Y.Offset + cardsHeight(false);
                local v187 = Kit.touchZone(u7.Root);

                if v186 + u183 > Kit.Base.Y - math.max(Kit.DockSpace or 0, not v187 and 0 or v187.Top) - 4 then
                    return false;
                end;

                if u184.Visible or (liveToasts() <= 0 or v186 + u183 + 80 <= Kit.Base.Y - 110) then
                    return not statusCovers(v186, u182, u183, u8.State.MyVote() == nil and "Vote" or nil);
                end;

                return false;
            end
        };
    end;

    local u188 = new("Frame", {
        Name = "Modal",
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 70,
        Size = UDim2.fromScale(1, 1),
        Parent = u7.Layers.Modal
    });
    local v189 = new("TextButton", {
        Name = "Dim",
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        BackgroundTransparency = 0.4,
        Selectable = false,
        ZIndex = 70,
        Size = UDim2.fromScale(1, 1),
        Paint = {
            BackgroundColor3 = "Dim"
        },
        Parent = u188
    });
    local u190 = {};
    local u191 = nil;
    u188:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 1046
        -- upvalues: Kit (copy), u188 (copy)
        Kit.overLanes("Dialog", u188.Visible);
    end);

    local function showNext() -- Line: 1050
        -- upvalues: u191 (ref), u190 (copy), GuiService (ref), Kit (copy), u188 (copy), new (copy), showNext (copy), u8 (copy), u7 (copy)
        if u191 or #u190 == 0 then
            return;
        end;

        u191 = table.remove(u190, 1);
        u191.PrevSelection = u191.PrevSelection or GuiService.SelectedObject;
        local Opts = u191.Opts;
        local math_min_ret = math.min(520, Kit.Base.X - 32);
        local u192 = Kit.panel({
            Name = "Dialog",
            Deco = true,
            Z = 71,
            Anchor = Vector2.new(0.5, 0.5),
            Pos = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(math_min_ret, 0),
            Auto = Enum.AutomaticSize.Y,
            Parent = u188
        });
        u192.SelectionGroup = true;
        u192.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
        u192.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
        u192.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
        u192.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
        u192.Active = true;
        u191.Card = u192;
        local v193 = Kit.body(u192, 71);
        Kit.pad(24, 26, 24, 26).Parent = v193;
        Kit.list(Enum.FillDirection.Vertical, 12, Enum.HorizontalAlignment.Center).Parent = v193;
        Kit.text({
            Font = "Display",
            Size = 26,
            Color = "Accent",
            Order = 1,
            Z = 72,
            Scaled = true,
            MinSize = 16,
            Text = string.upper(Opts.Title or "Are you sure?"),
            Dim = UDim2.new(1, 0, 0, 34),
            X = Enum.TextXAlignment.Center,
            Parent = v193
        });
        Kit.divider(3).Parent = v193;
        Kit.text({
            Size = 17,
            Order = 4,
            Z = 72,
            Rich = true,
            Text = Opts.Text or "",
            Dim = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            X = Enum.TextXAlignment.Center,
            Parent = v193
        });
        local u194;

        if Opts.Timeout and not Opts.NoTimer then
            u194 = Kit.text({
                Text = "",
                Size = 15,
                Font = "Mono",
                Color = "TextDim",
                Order = 5,
                Z = 72,
                Dim = UDim2.new(1, 0, 0, 20),
                X = Enum.TextXAlignment.Center,
                Parent = v193
            });
        else
            u194 = nil;
        end;

        local v195 = new("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 6,
            ZIndex = 72,
            Size = UDim2.new(1, 0, 0, 56),
            Parent = v193
        }, { Kit.list(Enum.FillDirection.Horizontal, 12, Enum.HorizontalAlignment.Center) });
        local u196 = false;

        local function finish(p197, p198) -- Line: 1084
            -- upvalues: u196 (ref), u191 (ref), u192 (copy), u188 (ref), GuiService (ref), showNext (ref), u8 (ref), u7 (ref)
            if u196 then
                return;
            end;

            u196 = true;
            local Cb = u191.Cb;
            local PrevSelection = u191.PrevSelection;
            u192:Destroy();
            u191 = nil;
            u188.Visible = false;
            GuiService.SelectedObject = nil;

            if Cb and not p198 then
                task.spawn(Cb, p197);
            end;

            showNext();

            if not (u191 or (not u8.Input or u8.Input:DeviceKind() ~= "Gamepad")) then
                task.defer(function() -- Line: 1102
                    -- upvalues: u191 (ref), GuiService (ref), u7 (ref), PrevSelection (copy)
                    if u191 or GuiService.SelectedObject then
                        return;
                    end;

                    local v199 = u7.Stack[#u7.Stack];
                    local v200 = PrevSelection and (PrevSelection.Parent and PrevSelection:IsA("GuiObject") and (PrevSelection.Visible and PrevSelection.Selectable)) and (not v199 or PrevSelection:IsDescendantOf(v199.Frame));

                    if v200 then
                        GuiService.SelectedObject = PrevSelection;

                        return;
                    end;

                    if v199 and u7.FocusWindow then
                        u7.FocusWindow(v199);
                    end;
                end);
            end;
        end;

        local u201;

        if Opts.NoCancel then
            u201 = nil;
        else
            u201 = Kit.button({
                Style = "Ghost",
                Order = 1,
                Z = 73,
                Text = Opts.Cancel or "Cancel",
                Size = UDim2.new(0.5, -6, 1, 0),
                Parent = v195,

                OnClick = function() -- Line: 1118, Name: OnClick
                    -- upvalues: finish (copy)
                    finish(false);
                end
            });
        end;

        local u202 = Kit.button({
            Order = 2,
            Z = 73,
            Sound = "Confirm",
            Text = Opts.Ok or "Confirm",
            Style = Opts.Danger and "Danger" or "Gold",
            Size = UDim2.new(0.5, -6, 1, 0),
            Parent = v195,

            OnClick = function() -- Line: 1121, Name: OnClick
                -- upvalues: finish (copy)
                finish(true);
            end
        });
        u191.Finish = finish;

        function u191.Focus() -- Line: 1125
            -- upvalues: GuiService (ref), Opts (copy), u201 (copy), u202 (copy)
            local v203;

            if Opts.Danger and u201 then
                v203 = u201;
            else
                v203 = u202;
            end;

            GuiService.SelectedObject = v203;
        end;

        u188.Visible = true;
        local v204 = new("UIScale", {
            Scale = 0.9,
            Parent = u192
        });
        Kit.tween(v204, Kit.Theme.Motion.Open, {
            Scale = 1
        }, Kit.Theme.Motion.EaseBack);

        if u8.Input and u8.Input:DeviceKind() == "Gamepad" then
            u191.Focus();
        end;

        if Opts.Timeout then
            task.spawn(function() -- Line: 1135
                -- upvalues: u196 (ref), Opts (copy), finish (copy), u194 (ref)
                local os_clock_ret = os.clock();

                while not u196 do
                    local v205 = Opts.Timeout - (os.clock() - os_clock_ret);

                    if v205 <= 0 then
                        finish(false);

                        return;
                    end;

                    if u194 then
                        u194.Text = string.format("Expires in %d s", (math.ceil(v205)));
                    end;

                    task.wait(0.2);
                end;
            end);
        end;
    end;

    function u1.Confirm(p206, p207) -- Line: 1153
        -- upvalues: u190 (copy), showNext (copy)
        local v208 = {
            Opts = p206,
            Cb = p207
        };
        table.insert(u190, v208);
        showNext();

        return v208;
    end;

    function u1.Withdraw(p209) -- Line: 1160
        -- upvalues: u191 (ref), u190 (copy)
        if not p209 then
            return;
        end;

        if u191 == p209 then
            if p209.Finish then
                p209.Finish(nil, true);
            end;

            return;
        end;

        local table_find_ret = table.find(u190, p209);

        if table_find_ret then
            table.remove(u190, table_find_ret);
        end;
    end;

    function u1.CloseModal() -- Line: 1176
        -- upvalues: u191 (ref)
        if not (u191 and u191.Finish) then
            return false;
        end;

        u191.Finish(false);

        return true;
    end;

    function u1.ModalOpen() -- Line: 1186
        -- upvalues: u191 (ref)
        return u191 ~= nil;
    end;

    function u1.FocusModal() -- Line: 1189
        -- upvalues: u191 (ref)
        if u191 and u191.Focus then
            u191.Focus();
        end;
    end;

    function u1.BackModal() -- Line: 1194
        -- upvalues: u191 (ref), u1 (ref)
        if not u191 then
            return false;
        end;

        if not (u191.Opts and u191.Opts.Sticky) then
            u1.CloseModal();
        end;

        return true;
    end;

    Kit.onPressOutside(v189, function() -- Line: 1204
        -- upvalues: u191 (ref)
        if u191 and (u191.Opts and not u191.Opts.Sticky) then
            return u191.Card;
        end;

        return nil;
    end, u1.CloseModal);

    local function busy() -- Line: 1210
        -- upvalues: u7 (copy), u8 (copy)
        if u7.Playing then
            return true;
        end;

        local State = u8.State;
        local v210 = State.Phase();

        if v210 == "EncoreIntro" or v210 == "EncoreOutro" then
            return true;
        end;

        local v211;

        if v210 == "Prepare" or v210 == "Performing" then
            v211 = State.MyChair() ~= nil;
        else
            v211 = false;
        end;

        return v211;
    end;

    local function inviteCard(p212, u213) -- Line: 1223
        -- upvalues: u100 (ref), new (copy), u11 (copy), Kit (copy), Theme (copy), fit (copy)
        u100 = u100 + 1;
        local v214 = new("Frame", {
            Name = "Invite",
            BackgroundTransparency = 1,
            ZIndex = 90,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = -1000000 - u100,
            Parent = u11
        });
        local v215 = Kit.panel({
            Name = "Card",
            Color = "PanelLift",
            Z = 90,
            StrokeTransparency = 0.05,
            Size = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            Radius = Theme.Radius.Medium,
            Parent = v214
        });
        Kit.pad(10, 12, 10, 12).Parent = v215;
        Kit.list(Enum.FillDirection.Vertical, 6).Parent = v215;
        Kit.text({
            Name = "Title",
            Font = "BodyBold",
            Size = 14,
            Color = "Accent",
            Order = 1,
            Z = 91,
            Truncate = true,
            Wrap = false,
            Text = string.upper(p212.Title or "Invite"),
            Dim = UDim2.new(1, 0, 0, 18),
            Parent = v215
        });
        Kit.text({
            Size = 14,
            Rich = true,
            Order = 3,
            Z = 91,
            Text = p212.Text or "",
            Dim = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            Parent = v215
        });
        local v216;

        if p212.NoCancel then
            v216 = nil;
        else
            v216 = Kit.text({
                Name = "Timer",
                Text = "",
                Size = 12,
                Font = "Mono",
                Color = "TextDim",
                Order = 4,
                Z = 91,
                Truncate = true,
                Wrap = false,
                Dim = UDim2.new(1, 0, 0, 16),
                Parent = v215
            });
        end;

        local math_max_ret = math.max(48, Kit.MinTouch or 0);
        local v217 = new("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 5,
            ZIndex = 91,
            Size = UDim2.new(1, 0, 0, math_max_ret),
            Parent = v215
        }, { Kit.list(Enum.FillDirection.Horizontal, 8) });
        local v218;

        if p212.NoCancel then
            v218 = nil;
        else
            v218 = Kit.button({
                Style = "Ghost",
                Order = 1,
                TextSize = 15,
                Z = 92,
                Text = p212.Cancel or "Decline",
                Size = UDim2.new(0.5, -4, 1, 0),
                Parent = v217,

                OnClick = function() -- Line: 1238, Name: OnClick
                    -- upvalues: u213 (copy)
                    u213(false);
                end
            });
        end;

        local button = Kit.button;
        local v219 = {
            Style = "Gold",
            Order = 2,
            TextSize = 15,
            Z = 92,
            Sound = "Confirm",
            Text = p212.Ok or "Accept"
        };
        local v220;

        if v218 then
            v220 = UDim2.new(0.5, -4, 1, 0);
        else
            v220 = UDim2.fromScale(1, 1);
        end;

        v219.Size = v220;
        v219.Parent = v217;

        function v219.OnClick() -- Line: 1241
            -- upvalues: u213 (copy)
            u213(true);
        end;

        local v221 = button(v219);

        if v218 then
            v218.Selectable = false;
        end;

        v221.Selectable = false;
        v215.Position = UDim2.fromOffset(40, 0);
        Kit.tween(v215, Theme.Motion.Toast, {
            Position = UDim2.fromOffset(0, 0)
        }, Theme.Motion.EaseBack);
        fit();

        return v214, v216;
    end;

    local u222 = {};

    local function consentPrompt(u223, u224) -- Line: 1257
        -- upvalues: u222 (copy), u1 (ref), inviteCard (copy), u7 (copy), u8 (copy), Kit (copy)
        local u225 = {
            Answered = false,
            Mode = nil,
            Deadline = os.clock() + (u223.Timeout or 30),
            Born = os.clock(),
            Notice = u223.NoCancel == true
        };
        table.insert(u222, u225);

        local function close() -- Line: 1260
            -- upvalues: u222 (ref), u225 (copy), u1 (ref)
            local table_find_ret = table.find(u222, u225);

            if table_find_ret then
                table.remove(u222, table_find_ret);
            end;

            if u225.Holder then
                u225.Holder:Destroy();
                u225.Holder = nil;
                u225.Timer = nil;
            end;

            if u225.Modal then
                local Modal = u225.Modal;
                u225.Modal = nil;
                u1.Withdraw(Modal);
            end;
        end;

        function u225.Answer(p226) -- Line: 1275
            -- upvalues: u225 (copy), close (copy), u224 (copy)
            if u225.Answered then
                return;
            end;

            u225.Answered = true;
            close();
            task.spawn(u224, p226);
        end;

        function u225.Expire() -- Line: 1283
            -- upvalues: u225 (copy), close (copy), u223 (copy), u224 (copy)
            if u225.Answered then
                return;
            end;

            u225.Answered = true;
            close();

            if u223.DeclineOnTimeout then
                task.spawn(u224, false);
            end;
        end;

        function u225.ShowModal() -- Line: 1293
            -- upvalues: u225 (copy), u1 (ref), u223 (copy)
            if u225.Holder then
                u225.Holder:Destroy();
                u225.Holder = nil;
                u225.Timer = nil;
            end;

            if u225.Modal then
                return;
            end;

            local v227 = u225.Deadline - os.clock();

            if v227 <= 0.5 then
                u225.Expire();

                return;
            end;

            u225.Mode = "Modal";
            u225.ShownAt = os.clock();
            u225.Modal = u1.Confirm({
                Title = u223.Title,
                Text = u223.Text,
                Ok = u223.Ok,
                Cancel = u223.Cancel,
                Timeout = v227,
                Sticky = not u223.NoCancel,
                NoCancel = u223.NoCancel,
                NoTimer = u223.NoCancel
            }, function(p228) -- Line: 1309
                -- upvalues: u225 (ref)
                u225.Modal = nil;

                if p228 then
                    u225.Answer(true);

                    return;
                end;

                if os.clock() >= u225.Deadline - 0.3 then
                    u225.Expire();

                    return;
                end;

                u225.Answer(false);
            end);
        end;

        function u225.ShowCard() -- Line: 1320
            -- upvalues: u225 (copy), u1 (ref), inviteCard (ref), u223 (copy)
            if u225.Modal then
                local Modal = u225.Modal;
                u225.Modal = nil;
                u1.Withdraw(Modal);
            end;

            if u225.Holder then
                return;
            end;

            u225.Mode = "Card";
            local v229, v230 = inviteCard(u223, u225.Answer);
            u225.Holder = v229;
            u225.Timer = v230;
        end;

        local v231;

        if u7.Playing then
            v231 = true;
        else
            local State = u8.State;
            local v232 = State.Phase();

            if v232 == "EncoreIntro" or v232 == "EncoreOutro" then
                v231 = true;
            elseif v232 == "Prepare" or v232 == "Performing" then
                v231 = State.MyChair() ~= nil;
            else
                v231 = false;
            end;
        end;

        if v231 then
            u225.ShowCard();
        else
            u225.ShowModal();
        end;

        task.spawn(function() -- Line: 1337
            -- upvalues: u225 (copy), Kit (ref)
            local Born = u225.Born;

            while not u225.Answered do
                local os_clock_ret = os.clock();
                local Deadline = Kit.NoticeBand.Deadline;
                local Deadline2 = u225.Deadline;
                local Born2 = u225.Born;
                local Notice = u225.Notice;

                if Notice then
                    if u225.Mode == "Card" then
                        Notice = Kit.noticeBand() ~= nil;
                    else
                        Notice = false;
                    end;
                end;

                u225.Deadline = Deadline(Deadline2, Born2, Born, os_clock_ret, Notice);
                local v233 = u225.Deadline - os_clock_ret;

                if v233 <= 0 then
                    u225.Expire();

                    return;
                end;

                if u225.Timer and u225.Timer.Parent then
                    u225.Timer.Text = string.format("Expires in %d s · answer now or after the song", (math.ceil(v233)));
                end;

                task.wait(0.25);
                Born = os_clock_ret;
            end;
        end);

        return u225;
    end;

    u1.Consent = consentPrompt;

    function u1.Notice(p234) -- Line: 1364
        -- upvalues: consentPrompt (copy)
        consentPrompt({
            NoCancel = true,
            Title = p234.Title,
            Text = p234.Text,
            Ok = p234.Ok or "OK",
            Timeout = p234.Timeout or 20
        }, function() -- Line: 1365
        end);
    end;

    local function reflow() -- Line: 1370
        -- upvalues: u7 (copy), u8 (copy), u222 (copy)
        local v235;

        if u7.Playing then
            v235 = true;
        else
            local State = u8.State;
            local v236 = State.Phase();

            if v236 == "EncoreIntro" or v236 == "EncoreOutro" then
                v235 = true;
            elseif v236 == "Prepare" or v236 == "Performing" then
                v235 = State.MyChair() ~= nil;
            else
                v235 = false;
            end;
        end;

        for _, v in table.clone(u222) do
            if not v.Answered then
                if v235 and (v.Mode == "Modal" and (v.Notice and os.clock() - (v.ShownAt or 0) > 3)) then
                    v.Expire();
                elseif v235 and v.Mode == "Modal" then
                    v.ShowCard();
                elseif not v235 and v.Mode == "Card" then
                    v.ShowModal();
                end;
            end;
        end;
    end;

    function u1.OnGameplay() -- Line: 1384
        -- upvalues: reflow (copy)
        task.defer(reflow);
    end;

    u8.State.PhaseChanged:Connect(function() -- Line: 1387
        -- upvalues: reflow (copy)
        task.defer(reflow);
    end);
    u8.State.Notified:Connect(function(u237) -- Line: 1392
        -- upvalues: u1 (ref), Kit (copy), u7 (copy), consentPrompt (copy), u8 (copy)
        local u238 = type(u237.Text) ~= "string" and "" or u237.Text;

        if u237.Kind == "FirstNotes" or u237.Kind == "Toast" and string.sub(u238, 1, 12) == "First notes!" then
            u1.Celebrate({
                Title = "First notes!",
                Text = "Your first 8 good notes. Keep going!",
                Icon = "♪",
                Amount = tonumber(u237.Reward) or tonumber(string.match(u238, "%+(%d+)"))
            });

            return;
        end;

        if u237.Kind ~= "Celebrate" and (u237.Kind ~= "StepReward" and u237.Kind ~= "FtueReward") then
            if u237.Kind == "Toast" then
                u1.Show(u238, u237.Style);

                return;
            end;

            if u237.Kind == "EncoreBooked" then
                u1.Show(u238, u237.Style or "Success");

                return;
            end;

            if u237.Kind == "EncoreGift" then
                Kit.sound("SoloAlert");
                local v239 = tonumber(u237.Place);
                local v240 = v239 == nil and "It\'s saved in the shop." or (v239 <= 1 and "You\'re up next song." or string.format("You\'re number %d in line.", v239));

                if type(u237.Song) == "string" then
                    v240 = v240 .. string.format("\nYour song: <b>%s</b>%s", tostring(u237.Song or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), type(u237.Instrument) ~= "string" and "" or " (" .. tostring(u237.Instrument or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. ")");
                end;

                u1.Notice({
                    Title = "Featured Encore",
                    Text = string.format("You received a Featured Encore Gift from <b>%s</b>!\n%s", tostring(u237.From or "a player" or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), v240)
                });

                return;
            end;

            if u237.Kind ~= "Announce" then
                if u237.Kind == "DedicationRequest" then
                    Kit.sound("SoloAlert");
                    consentPrompt({
                        Title = "Dedication request",
                        Ok = "Accept",
                        Cancel = "No thanks",
                        DeclineOnTimeout = false,
                        Text = string.format("<b>%s</b> would like the bandleader to dedicate a coming song to you, with this message on the stage marquee:\n<i>%s</i>\nAccept only if you\'re happy with that.", tostring(u237.From or "A player" or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), (tostring(u237.Text or "" or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))),
                        Timeout = u237.Expires or 30
                    }, function(p241) -- Line: 1474
                        -- upvalues: u8 (ref), u237 (copy), u1 (ref)
                        local v242 = u8.Actions.Call("DedicationRespond", {
                            requestId = u237.RequestId,
                            accept = p241
                        });

                        if v242.ok or not v242.err then
                            if v242.ok and p241 then
                                u1.Show("Thanks! The bandleader will announce it before a coming song.", "Success");
                            end;

                            return;
                        end;

                        u1.Show(v242.err, "Error");
                    end);
                end;

                return;
            end;

            Kit.sound("SoloAlert");
            local v243 = tonumber(u237.MinutesLeft);
            local v244 = tostring(u238 or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");

            if v243 and v243 > 1 then
                v244 = v244 .. string.format("\n<b>This server restarts in about %d minutes.</b>", v243);
            elseif v243 then
                v244 = v244 .. "\n<b>This server restarts in about a minute.</b>";
            end;

            u1.Notice({
                Timeout = 60,
                Title = type(u237.Title) ~= "string" and "Announcement" or u237.Title,
                Text = v244
            });
            pcall(function() -- Line: 1462
                -- upvalues: u238 (copy)
                local TextChannels = game:GetService("TextChatService"):FindFirstChild("TextChannels");

                if TextChannels then
                    TextChannels = TextChannels:FindFirstChild("RBXGeneral");
                end;

                if TextChannels then
                    TextChannels:DisplaySystemMessage("[Announcement] " .. tostring(u238 or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"));
                end;
            end);

            return;
        end;

        local v245 = ({
            FirstChair = { "Chair saved!", "You have a chair in the band.", "notes" },
            FirstReserve = { "Chair saved!", "You\'re in the band for a coming song.", "notes" },
            FirstVote = { "First vote!", "The room picks the next tune. Yours counts.", "ballot" },
            FirstSong = { "First song played!", "You played a whole song with the band.", "star" }
        })[u237.Step] or {};
        local v246 = tonumber(u237.Amount) or tonumber(u237.Reward);

        if not v246 then
            if u238 == "" then
                v246 = nil;
            else
                v246 = tonumber(string.match(u238, "%+(%d+)")) or nil;
            end;
        end;

        local v247 = u238 == "" and (v245[2] or "") or u238;

        if v246 then
            local string_gsub_ret = string.gsub(v247, "^%s*%+%d+%s*[^%.!]*[%.!]%s*", "");
            v247 = string_gsub_ret == "" and (v245[2] or "") or string_gsub_ret;
        end;

        local v248;

        if Kit.isIcon(u237.Icon) then
            v248 = u237.Icon;
        else
            v248 = v245[3] or "star";
        end;

        local u249 = {};
        local v250;

        if type(u237.Title) == "string" then
            v250 = u237.Title;
        else
            v250 = v245[1] or "Nice one!";
        end;

        u249.Title = v250;
        u249.Amount = v246;
        u249.Text = v247;
        u249.Icon = v248;
        local AutoSeat = u7.Screens.AutoSeat;

        if u237.Step == "FirstChair" and (AutoSeat and (AutoSeat.Later and AutoSeat.Later("Chair", function() -- Line: 1429
            -- upvalues: u1 (ref), u249 (copy)
            u1.Celebrate(u249);

            return true;
        end))) then
            return;
        end;

        u1.Celebrate(u249);
    end);
end;

return u1;