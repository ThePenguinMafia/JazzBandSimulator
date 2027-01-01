-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local UITheme = require(Shared.UITheme);
local Signal = require(Shared.Signal);
local Skins = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Skins"));
local NoticeBand = require(script.Parent.Parent:WaitForChild("Gameplay"):WaitForChild("NoticeBand"));
local u1 = {
    Theme = UITheme,
    C = UITheme.Color,
    Ctx = nil,
    Resized = Signal.new(),
    BottomPanelUp = false,
    BottomPanelChanged = Signal.new(),
    DockSpace = 0,
    DockChanged = Signal.new(),
    LanesChanged = Signal.new()
};
local u2 = nil;
u1.NoticeBand = NoticeBand;
local u3 = {};
local u4 = nil;
u1.RoomChanged = Signal.new();

local function pushRoom() -- Line: 73
    -- upvalues: u2 (ref), u3 (copy), NoticeBand (copy), u4 (ref), u1 (copy)
    if u2 then
        local v5 = nil;
        local v6 = false;

        for i, v in u3 do
            if not NoticeBand.On or NoticeBand.KEEPS[i] then
                if type(v) == "number" then
                    v5 = math.max(v5 or v, v);
                else
                    v6 = true;
                end;
            end;
        end;

        u2:SetAttribute("RoomBottom", v5);
        u2:SetAttribute("RoomOld", v6);
        u2:SetAttribute("Room", v5 ~= nil and true or v6);
        u2:SetAttribute("RoomTop", u4);
        local v7;

        if u1.noticeBand() then
            v7 = NoticeBand.Front(u3);
        else
            v7 = nil;
        end;

        local v8;

        if v7 == nil or v7 == "Warn" then
            v8 = false;
        else
            v8 = u1.WindowOpen ~= true;
        end;

        u2:SetAttribute("Notice", v8 or nil);
        u1.overLanes("Notices", v8);
    end;

    u1.RoomChanged:Fire();
end;

function u1.windowUp(p9) -- Line: 100
    -- upvalues: u1 (copy), pushRoom (copy)
    if u1.WindowOpen == true ~= (p9 == true) then
        u1.WindowOpen = p9 == true;
        pushRoom();
    end;
end;

function u1.noticeBand() -- Line: 109
    -- upvalues: u2 (ref), NoticeBand (copy), u1 (copy)
    local v10 = u2;
    local v11 = NoticeBand.On and (v10 and v10.Enabled) and tonumber(v10:GetAttribute("NoticeY"));
    local v12;

    if v11 then
        v12 = v10:FindFirstChild("Highway");
    else
        v12 = v11;
    end;

    if not (v12 and v12.Visible) then
        return nil;
    end;

    local math_max_ret = math.max(u1.Scale or 1, 0.01);
    local v13;

    if u1.Gui then
        v13 = u1.Gui.AbsolutePosition;
    else
        v13 = Vector2.zero;
    end;

    local v14 = tonumber(v10:GetAttribute("NoticeH")) or NoticeBand.LEAST;

    return {
        X = (v12.AbsolutePosition.X - v13.X) / math_max_ret + 4,
        Y = (v10.AbsolutePosition.Y + v11 - v13.Y) / math_max_ret,
        W = v12.AbsoluteSize.X / math_max_ret - 8,
        H = v14 / math_max_ret,
        Max = (tonumber(v10:GetAttribute("NoticeMax")) or v14) / math_max_ret
    };
end;

function u1.noticeTurn(p15) -- Line: 125
    -- upvalues: u1 (copy), NoticeBand (copy), u3 (copy)
    return u1.noticeBand() == nil and true or NoticeBand.Turn(u3, p15);
end;

function u1.seeThrough(p16, p17) -- Line: 129
    if p16:GetAttribute("See") ~= p17 then
        p16:SetAttribute("See", p17);
        local v18 = p16:GetAttribute("Disabled") == true and 0.55 or 0;
        p16.BackgroundTransparency = math.max(v18, p17 or 0);
    end;
end;

function u1.outlined(p19, p20) -- Line: 136
    -- upvalues: UITheme (copy), NoticeBand (copy)
    p19.TextStrokeColor3 = UITheme.Color.Black;
    p19.TextStrokeTransparency = NoticeBand.Outline(p20);
end;

function u1.roomBottom(p21) -- Line: 143
    -- upvalues: u3 (copy)
    local v22 = u3[p21];

    if type(v22) == "number" then
        return v22;
    end;

    return nil;
end;

function u1.room(p23, p24, p25) -- Line: 147
    -- upvalues: u3 (copy), pushRoom (copy)
    local v26;

    if p24 then
        v26 = (type(p25) ~= "number" or p25 ~= p25) and true or math.ceil(p25);
    else
        v26 = nil;
    end;

    if u3[p23] ~= v26 then
        u3[p23] = v26;
        pushRoom();
    end;
end;

function u1.lanesOldTop() -- Line: 157
    -- upvalues: u2 (ref)
    local v27 = u2 and u2.Enabled and tonumber(u2:GetAttribute("RoomH"));

    if v27 then
        return u2.AbsolutePosition.Y + u2.AbsoluteSize.Y - 8 - v27;
    end;

    return nil;
end;

function u1.lanesShown() -- Line: 165
    -- upvalues: u2 (ref)
    local v28;

    if u2 == nil then
        v28 = false;
    else
        v28 = u2.Enabled;
    end;

    return v28;
end;

function u1.bandStacks() -- Line: 171
    -- upvalues: u1 (copy)
    local v29;

    if u1.Narrow == true then
        v29 = u1.lanesOldTop() ~= nil;
    else
        v29 = false;
    end;

    return v29;
end;

function u1.roomTop(p30) -- Line: 175
    -- upvalues: u4 (ref), pushRoom (copy)
    local v31;

    if type(p30) == "number" then
        v31 = math.ceil(p30);
    else
        v31 = nil;
    end;

    if v31 ~= u4 then
        u4 = v31;
        pushRoom();
    end;
end;

local u32 = { "ChatWindowConfiguration", "ChatInputBarConfiguration" };

function u1.chatBottom() -- Line: 187
    -- upvalues: u32 (copy)
    local u33 = nil;
    pcall(function() -- Line: 189
        -- upvalues: u32 (ref), u33 (ref)
        local TextChatService = game:GetService("TextChatService");

        if TextChatService.ChatVersion ~= Enum.ChatVersion.TextChatService then
            return;
        end;

        if not game:GetService("StarterGui"):GetCoreGuiEnabled(Enum.CoreGuiType.Chat) then
            return;
        end;

        for _, v in u32 do
            local v34 = TextChatService:FindFirstChildOfClass(v);

            if v34 and (v34.Enabled and (v34.AbsoluteSize.X > 1 and v34.AbsoluteSize.Y > 1)) then
                u33 = math.max(u33 or 0, v34.AbsolutePosition.Y + v34.AbsoluteSize.Y);
            end;
        end;
    end);

    return u33;
end;

function u1.laneColumns(p35) -- Line: 207
    -- upvalues: u2 (ref), u1 (copy), u32 (copy)
    local v36 = u2;
    local v37;

    if v36 == nil then
        v37 = false;
    else
        v37 = v36:GetAttribute("Tall") == true;
    end;

    local v38 = v36 and v36.Parent;

    if v38 then
        if v37 or v36:GetAttribute("TopFree") == true then
            v38 = v36:FindFirstChild("Highway");
        else
            v38 = false;
        end;
    end;

    if not (v38 and (p35 or v36.Enabled and v38.Visible)) then
        return nil;
    end;

    local math_max_ret = math.max(u1.Scale or 1, 0.01);
    local v39 = v36.AbsoluteSize.X / math_max_ret;
    local v40 = (v38.AbsolutePosition.X - v36.AbsolutePosition.X) / math_max_ret;
    local v41 = v40 + v38.AbsoluteSize.X / math_max_ret;
    local u42 = (tonumber(v36:GetAttribute("PadTop")) or v36.AbsoluteSize.Y * 0.55) / math_max_ret - 8;

    local function column(p43, p44, p45) -- Line: 219
        -- upvalues: u42 (copy)
        return {
            X = p43,
            Y = p45,
            W = p44 - p43,
            H = math.max(80, u42 - p45)
        };
    end;

    local v46 = u1.TopbarLeft <= 0 and 8 or u1.TopbarBottom + 4;

    if not v37 then
        local u47 = nil;
        pcall(function() -- Line: 189
            -- upvalues: u32 (ref), u47 (ref)
            local TextChatService = game:GetService("TextChatService");

            if TextChatService.ChatVersion ~= Enum.ChatVersion.TextChatService then
                return;
            end;

            if not game:GetService("StarterGui"):GetCoreGuiEnabled(Enum.CoreGuiType.Chat) then
                return;
            end;

            for _, v in u32 do
                local v48 = TextChatService:FindFirstChildOfClass(v);

                if v48 and (v48.Enabled and (v48.AbsoluteSize.X > 1 and v48.AbsoluteSize.Y > 1)) then
                    u47 = math.max(u47 or 0, v48.AbsolutePosition.Y + v48.AbsoluteSize.Y);
                end;
            end;
        end);
        local v49 = u47;

        if v49 then
            local v50 = math.ceil((v49 - (u1.Gui and u1.Gui.AbsolutePosition.Y or 0)) / math_max_ret) + 8;

            if u42 - v50 >= 150 then
                v46 = math.max(v46, v50);
            end;
        end;
    end;

    local v51 = {
        Split = v37,
        Low = v36:GetAttribute("Low") == true,
        Left = {
            X = 8,
            Y = v46,
            W = v40 - 8 - 8,
            H = math.max(80, u42 - v46)
        }
    };
    local v52 = v41 + 8;
    v51.Right = {
        Y = 62,
        X = v52,
        W = v39 - 8 - v52,
        H = math.max(80, u42 - 62)
    };

    return v51;
end;

function u1.lanesRoom() -- Line: 242
    -- upvalues: u2 (ref), u1 (copy)
    local v53 = u2 and u2.Parent and u2:FindFirstChild("Highway");

    if v53 and v53.AbsoluteSize.X >= 1 then
        return (u2.AbsolutePosition.X + u2.AbsoluteSize.X - v53.AbsolutePosition.X - v53.AbsoluteSize.X) / math.max(u1.Scale or 1, 0.01);
    end;

    return nil;
end;

function u1.watchLanes(p54) -- Line: 249
    -- upvalues: u1 (copy), u2 (ref), pushRoom (copy), NoticeBand (copy), u32 (copy)
    local u55 = false;

    local function changed() -- Line: 251
        -- upvalues: u55 (ref), u1 (ref)
        if not u55 then
            u55 = true;
            task.defer(function() -- Line: 254
                -- upvalues: u55 (ref), u1 (ref)
                u55 = false;
                u1.LanesChanged:Fire();
            end);
        end;
    end;

    local function take(u56) -- Line: 260
        -- upvalues: u2 (ref), pushRoom (ref), changed (copy), u55 (ref), u1 (ref), NoticeBand (ref)
        if u56.Name ~= "JBS_Rhythm" or not u56:IsA("ScreenGui") then
            return;
        end;

        u2 = u56;
        pushRoom();
        u56:GetPropertyChangedSignal("Enabled"):Connect(changed);
        u56:GetAttributeChangedSignal("Tall"):Connect(changed);
        u56:GetAttributeChangedSignal("TopFree"):Connect(changed);
        u56:GetAttributeChangedSignal("Low"):Connect(changed);
        u56:GetAttributeChangedSignal("PadTop"):Connect(changed);

        local function floats() -- Line: 272
            -- upvalues: pushRoom (ref), u55 (ref), u1 (ref)
            pushRoom();

            if not u55 then
                u55 = true;
                task.defer(function() -- Line: 254
                    -- upvalues: u55 (ref), u1 (ref)
                    u55 = false;
                    u1.LanesChanged:Fire();
                end);
            end;
        end;

        u56:GetPropertyChangedSignal("Enabled"):Connect(pushRoom);
        u56:GetAttributeChangedSignal("NoticeY"):Connect(floats);
        u56:GetAttributeChangedSignal("Warn"):Connect(function() -- Line: 278
            -- upvalues: NoticeBand (ref), u1 (ref), u56 (copy)
            if NoticeBand.On then
                u1.room("Warn", u56:GetAttribute("Warn") == true);
            end;
        end);
        task.spawn(function() -- Line: 283
            -- upvalues: u56 (copy), floats (copy), changed (ref), u55 (ref), u1 (ref)
            local Highway = u56:WaitForChild("Highway", 10);
            local u57 = nil;

            if Highway then
                Highway:GetPropertyChangedSignal("Visible"):Connect(floats);
                Highway:GetPropertyChangedSignal("AbsoluteSize"):Connect(changed);
                Highway:GetPropertyChangedSignal("AbsolutePosition"):Connect(function() -- Line: 288
                    -- upvalues: Highway (copy), u57 (ref), u55 (ref), u1 (ref)
                    if Highway.AbsolutePosition.X ~= u57 then
                        u57 = Highway.AbsolutePosition.X;

                        if not u55 then
                            u55 = true;
                            task.defer(function() -- Line: 254
                                -- upvalues: u55 (ref), u1 (ref)
                                u55 = false;
                                u1.LanesChanged:Fire();
                            end);
                        end;
                    end;
                end);
            end;

            if not u55 then
                u55 = true;
                task.defer(function() -- Line: 254
                    -- upvalues: u55 (ref), u1 (ref)
                    u55 = false;
                    u1.LanesChanged:Fire();
                end);
            end;
        end);
    end;

    p54.ChildAdded:Connect(take);
    local JBS_Rhythm = p54:FindFirstChild("JBS_Rhythm");

    if JBS_Rhythm then
        take(JBS_Rhythm);
    end;

    pcall(function() -- Line: 304
        -- upvalues: u32 (ref), changed (copy), u55 (ref), u1 (ref)
        local TextChatService = game:GetService("TextChatService");

        local function watchChat(u58) -- Line: 306
            -- upvalues: u32 (ref), changed (ref), u55 (ref), u1 (ref)
            if table.find(u32, u58.ClassName) then
                for _, v in { "AbsolutePosition", "AbsoluteSize", "Enabled" } do
                    pcall(function() -- Line: 309
                        -- upvalues: u58 (copy), v (copy), changed (ref)
                        u58:GetPropertyChangedSignal(v):Connect(changed);
                    end);
                end;

                if not u55 then
                    u55 = true;
                    task.defer(function() -- Line: 254
                        -- upvalues: u55 (ref), u1 (ref)
                        u55 = false;
                        u1.LanesChanged:Fire();
                    end);
                end;
            end;
        end;

        for _, child in TextChatService:GetChildren() do
            watchChat(child);
        end;

        TextChatService.ChildAdded:Connect(watchChat);
    end);
end;

local u59 = {};

function u1.overLanes(p60, p61) -- Line: 325
    -- upvalues: u59 (copy), u1 (copy)
    u59[p60] = p61 and true or nil;

    if u1.Gui then
        u1.Gui.DisplayOrder = next(u59) and 25 or 10;
    end;
end;

u1.TouchZoneChanged = Signal.new();
local u62 = {
    Pending = false,
    Jump = nil,
    Started = false
};

local function touchChanged() -- Line: 341
    -- upvalues: u62 (copy), u1 (copy)
    if u62.Pending then
        return;
    end;

    u62.Pending = true;
    task.delay(0.15, function() -- Line: 346
        -- upvalues: u62 (ref), u1 (ref)
        u62.Pending = false;
        u1.TouchZoneChanged:Fire();
    end);
end;

local function watchTouchFrame(p63) -- Line: 357
    -- upvalues: u62 (copy), touchChanged (copy)
    if p63 and (p63:IsA("GuiObject") and u62.Frame ~= p63) then
        u62.Frame = p63;
        p63:GetPropertyChangedSignal("AbsoluteSize"):Connect(touchChanged);
        p63:GetPropertyChangedSignal("Visible"):Connect(touchChanged);
    end;
end;

local function watchTouchGui(p64) -- Line: 364
    -- upvalues: u62 (copy), touchChanged (copy), watchTouchFrame (copy), u1 (copy)
    if not (p64 and (p64:IsA("ScreenGui") and u62.Gui ~= p64)) then
        return;
    end;

    u62.Gui = p64;
    p64:GetPropertyChangedSignal("Enabled"):Connect(touchChanged);
    watchTouchFrame(p64:FindFirstChild("TouchControlFrame"));
    p64.ChildAdded:Connect(function(p65) -- Line: 371
        -- upvalues: watchTouchFrame (ref), u62 (ref), u1 (ref)
        if p65.Name == "TouchControlFrame" then
            watchTouchFrame(p65);

            if u62.Pending then
                return;
            end;

            u62.Pending = true;
            task.delay(0.15, function() -- Line: 346
                -- upvalues: u62 (ref), u1 (ref)
                u62.Pending = false;
                u1.TouchZoneChanged:Fire();
            end);
        end;
    end);
end;

local function startTouchWatch() -- Line: 378
    -- upvalues: u62 (copy), Players (copy), watchTouchGui (copy), u1 (copy), GuiService (copy), touchChanged (copy)
    if u62.Started then
        return;
    end;

    u62.Started = true;
    local v66 = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v66 then
        watchTouchGui(v66:FindFirstChild("TouchGui"));
        v66.ChildAdded:Connect(function(p67) -- Line: 387
            -- upvalues: watchTouchGui (ref), u62 (ref), u1 (ref)
            if p67.Name == "TouchGui" then
                watchTouchGui(p67);

                if u62.Pending then
                    return;
                end;

                u62.Pending = true;
                task.delay(0.15, function() -- Line: 346
                    -- upvalues: u62 (ref), u1 (ref)
                    u62.Pending = false;
                    u1.TouchZoneChanged:Fire();
                end);
            end;
        end);
        v66.ChildRemoved:Connect(function(p68) -- Line: 393
            -- upvalues: u62 (ref), u1 (ref)
            if p68.Name == "TouchGui" then
                if u62.Pending then
                    return;
                end;

                u62.Pending = true;
                task.delay(0.15, function() -- Line: 346
                    -- upvalues: u62 (ref), u1 (ref)
                    u62.Pending = false;
                    u1.TouchZoneChanged:Fire();
                end);
            end;
        end);
    end;

    GuiService:GetPropertyChangedSignal("TouchControlsEnabled"):Connect(touchChanged);
end;

function u1.touchZone(p69) -- Line: 401
    -- upvalues: startTouchWatch (copy), Players (copy), watchTouchGui (copy), watchTouchFrame (copy), GuiService (copy), u62 (copy), touchChanged (copy), u1 (copy)
    startTouchWatch();
    local v70 = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v70 then
        v70 = v70:FindFirstChild("TouchGui");
    end;

    watchTouchGui(v70);

    if v70 and v70:IsA("ScreenGui") then
        watchTouchFrame(v70:FindFirstChild("TouchControlFrame"));
    end;

    local v71 = v70 and v70:IsA("ScreenGui") and (v70.Enabled and GuiService.TouchControlsEnabled) and v70:FindFirstChild("TouchControlFrame");

    if not (v71 and (v71:IsA("GuiObject") and (v71.Visible and p69))) then
        return nil;
    end;

    local v72 = v71:FindFirstChild("DynamicThumbstickFrame") or v71:FindFirstChild("ThumbstickFrame");

    if v72 and (v72:IsA("GuiObject") and u62.Area ~= v72) then
        u62.Area = v72;
        v72:GetPropertyChangedSignal("AbsoluteSize"):Connect(touchChanged);
        v72:GetPropertyChangedSignal("Visible"):Connect(touchChanged);
    end;

    local math_max_ret = math.max(u1.Scale or 1, 0.01);
    local AbsolutePosition = p69.AbsolutePosition;
    local v73 = p69.AbsoluteSize.X / math_max_ret;
    local v74 = p69.AbsoluteSize.Y / math_max_ret;
    local v75 = {
        Left = 0,
        Top = 0,
        Right = v73,
        W = v73
    };
    local JumpButton = v71:FindFirstChild("JumpButton");
    local v76;

    if JumpButton and (JumpButton:IsA("GuiObject") and (JumpButton.Visible and JumpButton.AbsoluteSize.X > 0)) then
        v76 = true;
        v75.Right = (JumpButton.AbsolutePosition.X - AbsolutePosition.X) / math_max_ret - 10;
        v75.Top = v74 - (JumpButton.AbsolutePosition.Y - AbsolutePosition.Y) / math_max_ret + 10;
        v75.Jump = v75.Top;

        if u62.Jump ~= JumpButton then
            u62.Jump = JumpButton;
            JumpButton:GetPropertyChangedSignal("AbsolutePosition"):Connect(touchChanged);
            JumpButton:GetPropertyChangedSignal("Visible"):Connect(touchChanged);
        end;
    else
        v76 = false;
    end;

    local DynamicThumbstickFrame = v71:FindFirstChild("DynamicThumbstickFrame");
    local v77 = DynamicThumbstickFrame and (DynamicThumbstickFrame:IsA("GuiObject") and (DynamicThumbstickFrame.Visible and DynamicThumbstickFrame:FindFirstChild("ThumbstickStart"))) or nil;

    if not v77 then
        v77 = v71:FindFirstChild("ThumbstickFrame");

        if not (v77 and (v77:IsA("GuiObject") and v77.Visible)) then
            v77 = nil;
        end;
    end;

    if v77 and (v77:IsA("GuiObject") and v77.AbsoluteSize.X > 0) then
        v76 = true;
        local v78 = (v77.AbsolutePosition.X + v77.AbsoluteSize.X - AbsolutePosition.X) / math_max_ret + 10;
        local v79 = v74 - (v77.AbsolutePosition.Y - AbsolutePosition.Y) / math_max_ret + 10;

        if (v77.AbsolutePosition.X + v77.AbsoluteSize.X / 2 - AbsolutePosition.X) / math_max_ret < v73 * 0.5 and v79 < v74 * 0.45 then
            v75.Left = v78;
            v75.Top = math.max(v75.Top, v79);
        elseif v75.Right < v73 then
            v75.Left = v73 - v75.Right;
        end;
    end;

    if v76 then
        return v75;
    end;

    return nil;
end;

function u1.throwBarWidth() -- Line: 465
    -- upvalues: u1 (copy)
    local v80;

    if u1.Narrow == true then
        v80 = false;
    else
        v80 = u1.Base.Y < 520;
    end;

    local v81 = u1.throwBarOwn(v80, u1.Base.X < 720) * u1.SMALL;

    return math.ceil(v81);
end;

function u1.throwBarOwn(p82, p83) -- Line: 470
    -- upvalues: u1 (copy)
    if not p83 then
        return p82 and 200 or 184;
    end;

    if not p82 then
        return 96;
    end;

    local v84 = 2 * u1.throwNameW() + 24;

    return math.max(160, v84);
end;

function u1.throwNameW() -- Line: 478
    -- upvalues: u1 (copy)
    local v85 = u1.smallFloor();
    local v86 = math.max(v85, 14) * 3.65;

    return math.ceil(v86) + 9;
end;

function u1.touchSpan(p87) -- Line: 482
    if not p87 then
        return nil;
    end;

    local v88 = math.min(p87.W / 2 - p87.Left, p87.Right - p87.W / 2) * 2;
    local math_floor_ret = math.floor(v88);

    return math.max(0, math_floor_ret);
end;

u1.Base = Vector2.new(1280, 720);
u1.Scale = 1;
u1.Compact = false;
u1.Narrow = false;
u1.TopInset = 72;
u1.TopbarLeft = 0;
u1.TopbarRight = 0;
u1.TopbarBottom = 0;
u1.MinTouch = 0;
u1.MinText = 0;
u1.MinBody = 0;
u1.BODY_FROM = 16;
u1.SMALL = UITheme.Small;

function u1.smallFloor() -- Line: 518
    -- upvalues: u1 (copy)
    local v89 = 9.4 / (math.max(u1.Scale or 1, 0.01) * u1.SMALL) - 1e-6;

    return math.ceil(v89);
end;

function u1.small(p90) -- Line: 522
    -- upvalues: u1 (copy)
    for _, descendant in p90:GetDescendants() do
        if descendant:IsA("TextLabel") then
            descendant:SetAttribute("Small", true);
            u1.minText(descendant, descendant:GetAttribute("DesignTextSize") or descendant.TextSize);
        end;
    end;

    return p90;
end;

function u1.textFloor(p91, p92) -- Line: 532
    -- upvalues: u1 (copy)
    if p91:GetAttribute("Small") then
        return u1.smallFloor();
    end;

    if p91:GetAttribute("BodyText") and u1.BODY_FROM <= p92 then
        return math.max(u1.MinText, u1.MinBody);
    end;

    return u1.MinText;
end;

function u1.minText(p93, p94) -- Line: 545
    -- upvalues: u1 (copy)
    p93:SetAttribute("DesignTextSize", p94);
    local v95 = u1.textFloor(p93, p94);
    local math_max_ret = math.max(p94, v95);
    local math_min_ret = math.min(100, math_max_ret);
    p93.TextSize = math_min_ret;
    p93:SetAttribute("AppliedTextSize", math_min_ret);
end;

function u1.minScaled(p96) -- Line: 553
    -- upvalues: u1 (copy)
    local v97 = p96:GetAttribute("DesignMin") or p96.MinTextSize;
    p96:SetAttribute("DesignMin", v97);
    local math_max_ret = math.max(v97, u1.MinText);
    local math_min_ret = math.min(100, math_max_ret);

    if p96.MaxTextSize < math_min_ret then
        p96.MaxTextSize = math_min_ret;
    end;

    p96.MinTextSize = math_min_ret;
end;

local u98 = {};

local function stopFitting(p99) -- Line: 584
    -- upvalues: u98 (copy)
    local v100 = u98[p99];
    u98[p99] = nil;

    if v100 then
        for _, v in v100 do
            v:Disconnect();
        end;
    end;
end;

function u1.scaleDown(u101, u102) -- Line: 593
    -- upvalues: u98 (copy), u1 (copy)
    local v103 = u98[u101] ~= nil;
    local v104 = u98[u101];
    u98[u101] = nil;

    if v104 then
        for _, v in v104 do
            v:Disconnect();
        end;
    end;

    u101.TextScaled = false;
    local u105 = 0;
    local u106 = nil;
    local u107 = nil;

    local function fit() -- Line: 598
        -- upvalues: u105 (ref), u101 (copy), u1 (ref), u106 (ref), u107 (ref), u102 (copy)
        u105 = u105 + 1;
        local u108 = u105;
        task.defer(function() -- Line: 601
            -- upvalues: u108 (copy), u105 (ref), u101 (ref), u1 (ref), u106 (ref), u107 (ref), u102 (ref)
            if u108 ~= u105 or not u101.Parent then
                return;
            end;

            local v109 = u101;
            local v110 = 1;

            while v109 and not v109:IsA("LayerCollector") do
                local v111 = v109:FindFirstChildOfClass("UIScale");

                if v111 then
                    v110 = v110 * v111.Scale;
                end;

                v109 = v109.Parent;
            end;

            local math_max_ret = math.max(v110, 0.01);
            local math_floor_ret = math.floor(u101.AbsoluteSize.X / math_max_ret + 0.5);
            local math_floor_ret2 = math.floor(u101.AbsoluteSize.Y / math_max_ret + 0.5);
            local v112;

            if u101.RichText then
                v112 = u101.Text:gsub("<[^>]+>", "");
            else
                v112 = u101.Text;
            end;

            if math_floor_ret < 4 or v112 == "" then
                return;
            end;

            local v113 = u101:GetAttribute("DesignTextSize") or u101.TextSize;
            local table_concat_ret = table.concat({
                v112,
                math_floor_ret,
                math_floor_ret2,
                v113,
                u1.MinText,
                u1.MinBody,
                u1.Scale or 1
            }, "|");

            if table_concat_ret == u106 and u101.TextSize == u107 then
                return;
            end;

            local v114 = u1.textFloor(u101, v113);
            local v115;

            if u101:GetAttribute("Small") then
                v115 = u1.SMALL;
            else
                v115 = nil;
            end;

            local math_max_ret2 = math.max(v113, v114);
            local math_min_ret = math.min(100, math_max_ret2);
            local math_min_ret2 = math.min(u102 or v113, math_min_ret);
            local math_max_ret3 = math.max(v114, math_min_ret2);
            local FontFace = u101.FontFace;
            local v116 = nil;
            local v117 = 1;

            for i = math_min_ret, math_max_ret3, -1 do
                if u1.measure(v112, FontFace, i, nil, v115).X <= math_floor_ret - 2 then
                    v116 = i;
                    break;
                end;

                local _ = i;
            end;

            if not v116 then
                for i = math_min_ret, math_max_ret3, -1 do
                    local v118 = u1.measure(v112, FontFace, i, math_floor_ret - 2, v115);

                    if v118.Y <= math_floor_ret2 + 1 and v118.Y <= i * 2.6 then
                        v116 = i;
                        v117 = 2;
                        break;
                    end;

                    local _ = i;
                end;
            end;

            if u108 ~= u105 then
                return;
            end;

            local v119;

            if v117 > 1 then
                v119 = true;
            elseif v116 == nil then
                v119 = u101.TextWrapped;
            else
                v119 = false;
            end;

            u101.TextWrapped = v119;
            local v120 = v116 or math_max_ret3;
            u101.TextSize = v120;
            u101:SetAttribute("AppliedTextSize", v120);
            u101:SetAttribute("FitLines", v117);
            u106 = table_concat_ret;
            u107 = v120;
        end);
    end;

    u98[u101] = { u101:GetPropertyChangedSignal("Text"):Connect(fit), u101:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit), u1.Resized:Connect(function(p121, p122, p123, p124) -- Line: 666
            -- upvalues: u105 (ref), u101 (copy), u1 (ref), u106 (ref), u107 (ref), u102 (copy)
            if not p124 then
                u105 = u105 + 1;
                local u125 = u105;
                task.defer(function() -- Line: 601
                    -- upvalues: u125 (copy), u105 (ref), u101 (ref), u1 (ref), u106 (ref), u107 (ref), u102 (ref)
                    if u125 ~= u105 or not u101.Parent then
                        return;
                    end;

                    local v126 = u101;
                    local v127 = 1;

                    while v126 and not v126:IsA("LayerCollector") do
                        local v128 = v126:FindFirstChildOfClass("UIScale");

                        if v128 then
                            v127 = v127 * v128.Scale;
                        end;

                        v126 = v126.Parent;
                    end;

                    local math_max_ret = math.max(v127, 0.01);
                    local math_floor_ret = math.floor(u101.AbsoluteSize.X / math_max_ret + 0.5);
                    local math_floor_ret2 = math.floor(u101.AbsoluteSize.Y / math_max_ret + 0.5);
                    local v129;

                    if u101.RichText then
                        v129 = u101.Text:gsub("<[^>]+>", "");
                    else
                        v129 = u101.Text;
                    end;

                    if math_floor_ret < 4 or v129 == "" then
                        return;
                    end;

                    local v130 = u101:GetAttribute("DesignTextSize") or u101.TextSize;
                    local table_concat_ret = table.concat({
                        v129,
                        math_floor_ret,
                        math_floor_ret2,
                        v130,
                        u1.MinText,
                        u1.MinBody,
                        u1.Scale or 1
                    }, "|");

                    if table_concat_ret == u106 and u101.TextSize == u107 then
                        return;
                    end;

                    local v131 = u1.textFloor(u101, v130);
                    local v132;

                    if u101:GetAttribute("Small") then
                        v132 = u1.SMALL;
                    else
                        v132 = nil;
                    end;

                    local math_max_ret2 = math.max(v130, v131);
                    local math_min_ret = math.min(100, math_max_ret2);
                    local math_min_ret2 = math.min(u102 or v130, math_min_ret);
                    local math_max_ret3 = math.max(v131, math_min_ret2);
                    local FontFace = u101.FontFace;
                    local v133 = nil;
                    local v134 = 1;

                    for i = math_min_ret, math_max_ret3, -1 do
                        if u1.measure(v129, FontFace, i, nil, v132).X <= math_floor_ret - 2 then
                            v133 = i;
                            break;
                        end;

                        local _ = i;
                    end;

                    if not v133 then
                        for i = math_min_ret, math_max_ret3, -1 do
                            local v135 = u1.measure(v129, FontFace, i, math_floor_ret - 2, v132);

                            if v135.Y <= math_floor_ret2 + 1 and v135.Y <= i * 2.6 then
                                v133 = i;
                                v134 = 2;
                                break;
                            end;

                            local _ = i;
                        end;
                    end;

                    if u125 ~= u105 then
                        return;
                    end;

                    local v136;

                    if v134 > 1 then
                        v136 = true;
                    elseif v133 == nil then
                        v136 = u101.TextWrapped;
                    else
                        v136 = false;
                    end;

                    u101.TextWrapped = v136;
                    local v137 = v133 or math_max_ret3;
                    u101.TextSize = v137;
                    u101:SetAttribute("AppliedTextSize", v137);
                    u101:SetAttribute("FitLines", v134);
                    u106 = table_concat_ret;
                    u107 = v137;
                end);
            end;
        end) };

    if not v103 then
        u101.Destroying:Once(function() -- Line: 673
            -- upvalues: u101 (copy), u98 (ref)
            local v138 = u101;
            local v139 = u98[v138];
            u98[v138] = nil;

            if v139 then
                for _, v in v139 do
                    v:Disconnect();
                end;
            end;
        end);
    end;

    u105 = u105 + 1;
    local u140 = u105;
    task.defer(function() -- Line: 601
        -- upvalues: u140 (copy), u105 (ref), u101 (copy), u1 (ref), u106 (ref), u107 (ref), u102 (copy)
        if u140 ~= u105 or not u101.Parent then
            return;
        end;

        local v141 = u101;
        local v142 = 1;

        while v141 and not v141:IsA("LayerCollector") do
            local v143 = v141:FindFirstChildOfClass("UIScale");

            if v143 then
                v142 = v142 * v143.Scale;
            end;

            v141 = v141.Parent;
        end;

        local math_max_ret = math.max(v142, 0.01);
        local math_floor_ret = math.floor(u101.AbsoluteSize.X / math_max_ret + 0.5);
        local math_floor_ret2 = math.floor(u101.AbsoluteSize.Y / math_max_ret + 0.5);
        local v144;

        if u101.RichText then
            v144 = u101.Text:gsub("<[^>]+>", "");
        else
            v144 = u101.Text;
        end;

        if math_floor_ret < 4 or v144 == "" then
            return;
        end;

        local v145 = u101:GetAttribute("DesignTextSize") or u101.TextSize;
        local table_concat_ret = table.concat({
            v144,
            math_floor_ret,
            math_floor_ret2,
            v145,
            u1.MinText,
            u1.MinBody,
            u1.Scale or 1
        }, "|");

        if table_concat_ret == u106 and u101.TextSize == u107 then
            return;
        end;

        local v146 = u1.textFloor(u101, v145);
        local v147;

        if u101:GetAttribute("Small") then
            v147 = u1.SMALL;
        else
            v147 = nil;
        end;

        local math_max_ret2 = math.max(v145, v146);
        local math_min_ret = math.min(100, math_max_ret2);
        local math_min_ret2 = math.min(u102 or v145, math_min_ret);
        local math_max_ret3 = math.max(v146, math_min_ret2);
        local FontFace = u101.FontFace;
        local v148 = nil;
        local v149 = 1;

        for i = math_min_ret, math_max_ret3, -1 do
            if u1.measure(v144, FontFace, i, nil, v147).X <= math_floor_ret - 2 then
                v148 = i;
                break;
            end;

            local _ = i;
        end;

        if not v148 then
            for i = math_min_ret, math_max_ret3, -1 do
                local v150 = u1.measure(v144, FontFace, i, math_floor_ret - 2, v147);

                if v150.Y <= math_floor_ret2 + 1 and v150.Y <= i * 2.6 then
                    v148 = i;
                    v149 = 2;
                    break;
                end;

                local _ = i;
            end;
        end;

        if u140 ~= u105 then
            return;
        end;

        local v151;

        if v149 > 1 then
            v151 = true;
        elseif v148 == nil then
            v151 = u101.TextWrapped;
        else
            v151 = false;
        end;

        u101.TextWrapped = v151;
        local v152 = v148 or math_max_ret3;
        u101.TextSize = v152;
        u101:SetAttribute("AppliedTextSize", v152);
        u101:SetAttribute("FitLines", v149);
        u106 = table_concat_ret;
        u107 = v152;
    end);

    return u101;
end;

u1.Measured = {};

function u1.measure(u153, p154, u155, u156, p157) -- Line: 685
    -- upvalues: u1 (copy), UITheme (copy), GuiService (copy)
    local u158 = math.max(u1.Scale or 1, 0.01) * (p157 or 1);
    local u159;

    if typeof(p154) == "Font" then
        u159 = p154;
    else
        u159 = UITheme.Font[p154];
    end;

    if typeof(p154) == "Font" then
        p154 = p154.Family .. "/" .. p154.Weight.Name .. "/" .. p154.Style.Name;
    end;

    local table_concat_ret = table.concat({
        u153,
        p154,
        u155,
        u156 or 0,
        u158,
        (tostring(GuiService.PreferredTextSize))
    }, "|");
    local v160 = u1.Measured[table_concat_ret];

    if v160 then
        return v160;
    end;

    local success, result = pcall(function() -- Line: 695
        -- upvalues: u153 (copy), u159 (copy), u155 (copy), u158 (copy), u156 (copy)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u153;
        GetTextBoundsParams.Font = u159;
        GetTextBoundsParams.Size = u155 * u158;
        GetTextBoundsParams.Width = not u156 and 100000 or u156 * u158;

        return game:GetService("TextService"):GetTextBoundsAsync(GetTextBoundsParams) / u158;
    end);

    if not success or typeof(result) ~= "Vector2" then
        local v161 = #u153 * u155 * 0.62;

        if u156 then
            local Vector2_new = Vector2.new;
            local math_min_ret = math.min(v161, u156);
            local v162 = v161 / math.max(u156, 1);
            result = Vector2_new(math_min_ret, u155 * 1.3 * math.ceil(v162));
        else
            result = Vector2.new(v161, u155 * 1.3);
        end;
    end;

    u1.Measured[table_concat_ret] = result;

    return result;
end;

function u1.lines(p163, p164, p165, p166) -- Line: 714
    -- upvalues: u1 (copy)
    if p163 == "" then
        local Y = u1.measure("Hg", p164, p165).Y;

        return 1, math.ceil(Y);
    end;

    local Y = u1.measure("Hg", p164, p165).Y;
    local math_ceil_ret = math.ceil(Y);

    if u1.measure(p163, p164, p165).X <= p166 - 2 then
        return 1, math_ceil_ret;
    end;

    local v167 = u1.measure(p163, p164, p165, p166 - 2).Y / math_ceil_ret - 0.05;
    local math_ceil_ret2 = math.ceil(v167);

    return math.max(2, math_ceil_ret2), math_ceil_ret;
end;

function u1.touchMinFor(p168) -- Line: 729
    -- upvalues: u1 (copy)
    if p168 then
        p168 = p168.Parent;
    end;

    if p168 and p168:FindFirstChildOfClass("UIGridLayout") then
        return Vector2.zero;
    end;

    return Vector2.new(u1.MinTouch, u1.MinTouch);
end;

local function clampCell(p169) -- Line: 738
    -- upvalues: u1 (copy)
    local Attribute = p169:GetAttribute("DesignCell");

    if typeof(Attribute) ~= "UDim2" then
        return;
    end;

    if typeof(p169:GetAttribute("AppliedCell")) == "UDim2" and p169.CellSize ~= p169:GetAttribute("AppliedCell") then
        Attribute = p169.CellSize;
        p169:SetAttribute("DesignCell", Attribute);
    end;

    local MinTouch = u1.MinTouch;
    local UDim2_new = UDim2.new;
    local Scale = Attribute.X.Scale;
    local v170;

    if Attribute.X.Scale == 0 then
        v170 = math.max(Attribute.X.Offset, MinTouch);
    else
        v170 = Attribute.X.Offset;
    end;

    local Scale2 = Attribute.Y.Scale;
    local v171;

    if Attribute.Y.Scale == 0 then
        v171 = math.max(Attribute.Y.Offset, MinTouch);
    else
        v171 = Attribute.Y.Offset;
    end;

    local v172 = UDim2_new(Scale, v170, Scale2, v171);
    p169:SetAttribute("AppliedCell", v172);
    p169.CellSize = v172;
end;

function u1.touchGrid(u173) -- Line: 755
    -- upvalues: clampCell (copy)
    u173:SetAttribute("DesignCell", u173.CellSize);
    clampCell(u173);
    u173:GetPropertyChangedSignal("CellSize"):Connect(function() -- Line: 758
        -- upvalues: u173 (copy), clampCell (ref)
        if u173.CellSize ~= u173:GetAttribute("AppliedCell") then
            u173:SetAttribute("DesignCell", u173.CellSize);
            clampCell(u173);
        end;
    end);
end;

function u1.applyMinimums(p174) -- Line: 767
    -- upvalues: u1 (copy), clampCell (copy)
    for _, descendant in p174:GetDescendants() do
        if descendant:IsA("UISizeConstraint") then
            if descendant.Name == "TouchMin" then
                local v175;

                if descendant:GetAttribute("TouchAxis") == "Y" then
                    v175 = Vector2.new(0, u1.MinTouch);
                else
                    local Parent = descendant.Parent;

                    if Parent then
                        Parent = Parent.Parent;
                    end;

                    if Parent and Parent:FindFirstChildOfClass("UIGridLayout") then
                        v175 = Vector2.zero;
                    else
                        v175 = Vector2.new(u1.MinTouch, u1.MinTouch);
                    end;
                end;

                descendant.MinSize = v175;
            end;
        elseif descendant:IsA("UIGridLayout") then
            clampCell(descendant);
        elseif descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
            local Attribute = descendant:GetAttribute("DesignTextSize");

            if Attribute then
                if descendant.TextSize ~= descendant:GetAttribute("AppliedTextSize") then
                    Attribute = descendant.TextSize;
                end;

                u1.minText(descendant, Attribute);
            end;
        elseif descendant:IsA("UITextSizeConstraint") and descendant:GetAttribute("DesignMin") then
            local v176 = descendant:GetAttribute("DesignMin") or descendant.MinTextSize;
            descendant:SetAttribute("DesignMin", v176);
            local math_max_ret = math.max(v176, u1.MinText);
            local math_min_ret = math.min(100, math_max_ret);

            if descendant.MaxTextSize < math_min_ret then
                descendant.MaxTextSize = math_min_ret;
            end;

            descendant.MinTextSize = math_min_ret;
        end;
    end;
end;

local u177 = { "Scale", "MinTouch", "MinText", "MinBody" };
local u178 = { "BaseX", "BaseY", "Compact", "Narrow" };
local u179 = { "TopbarLeft", "TopbarRight", "TopbarBottom", "TopInset", "GuiX", "GuiY" };

function u1.layoutState(p180) -- Line: 807
    -- upvalues: u1 (copy)
    return {
        Scale = u1.Scale,
        MinTouch = u1.MinTouch,
        MinText = u1.MinText,
        MinBody = u1.MinBody,
        BaseX = u1.Base.X,
        BaseY = u1.Base.Y,
        Compact = u1.Compact,
        Narrow = u1.Narrow,
        TopbarLeft = u1.TopbarLeft,
        TopbarRight = u1.TopbarRight,
        TopbarBottom = u1.TopbarBottom,
        TopInset = u1.TopInset,
        GuiX = not p180 and 0 or p180.X,
        GuiY = not p180 and 0 or p180.Y
    };
end;

local function differs(p181, p182, p183) -- Line: 816
    for _, v in p183 do
        if p181[v] ~= p182[v] then
            return true;
        end;
    end;

    return false;
end;

function u1.relayoutNeeds(p184, p185) -- Line: 827
    -- upvalues: u177 (copy), u178 (copy), u179 (copy)
    if not p184 then
        return true, true, false;
    end;

    local v186 = false;

    for _, v in u177 do
        if p184[v] ~= p185[v] then
            v186 = true;
            break;
        end;
    end;

    local v187;

    if v186 then
        v187 = v186;
    else
        v187 = false;

        for _, v in u178 do
            if p184[v] ~= p185[v] then
                v187 = true;
                break;
            end;
        end;
    end;

    local v188 = not v187;

    if v188 then
        v188 = false;

        for _, v in u179 do
            if p184[v] ~= p185[v] then
                v188 = true;
                break;
            end;
        end;
    end;

    return v186, v187 or v188, v188;
end;

function u1.coalesce(u189, p190) -- Line: 840
    local u191 = p190 or task.defer;
    local u192 = false;

    return function() -- Line: 843
        -- upvalues: u192 (ref), u191 (ref), u189 (copy)
        if u192 then
            return;
        end;

        u192 = true;
        u191(function() -- Line: 848
            -- upvalues: u192 (ref), u189 (ref)
            u192 = false;
            u189();
        end);
    end;
end;

function u1.relayouter(u193, u194, u195, p196) -- Line: 863
    -- upvalues: u1 (copy)
    local u197;

    if p196 and p196.clock then
        u197 = p196.clock;
    else
        u197 = os.clock;
    end;

    local u198;

    if p196 and p196.delay then
        u198 = p196.delay;
    else
        u198 = task.delay;
    end;

    local u199 = nil;
    local u200 = false;
    local u201 = nil;
    local u202 = false;

    return {
        full = function() -- Line: 868, Name: full
            -- upvalues: u200 (ref)
            u200 = true;
        end,

        step = function(p203) -- Line: 871, Name: step
            -- upvalues: u200 (ref), u1 (ref), u199 (ref), u197 (copy), u201 (ref), u202 (ref), u198 (copy), u195 (copy), u193 (copy), u194 (copy)
            local v204, v205, v206;

            if u200 then
                v204 = false;
                v205 = true;
                v206 = true;
            else
                v205, v206, v204 = u1.relayoutNeeds(u199, p203);
            end;

            local v207 = u197();

            if v204 and (u201 and v207 < u201 + 0.1) then
                if not u202 then
                    u202 = true;
                    u198(u201 + 0.1 - v207, function() -- Line: 882
                        -- upvalues: u202 (ref), u195 (ref)
                        u202 = false;
                        u195();
                    end);
                end;

                return false, false, false;
            end;

            if v205 then
                u193();
            end;

            u199 = p203;
            u200 = false;

            if v204 then
                u201 = v207;
            end;

            if v206 then
                u194(v204);
            end;

            return v205, v206, v204;
        end
    };
end;

u1.HighContrast = false;
local Color = UITheme.Color;
local u208 = {
    Panel = { Color.Charcoal, Color3.fromRGB(0, 0, 0) },
    PanelLift = { Color.CharcoalSoft, Color3.fromRGB(14, 14, 16) },
    PanelHi = { Color.CharcoalLift, Color3.fromRGB(26, 26, 30) },
    Text = { Color.Cream, Color3.fromRGB(255, 255, 255) },
    TextDim = { Color.CreamDim, Color3.fromRGB(225, 225, 225) },
    Accent = { Color.Brass, Color3.fromRGB(255, 214, 120) },
    AccentBright = { Color.BrassBright, Color3.fromRGB(255, 230, 160) },
    Stroke = { Color.Brass, Color3.fromRGB(255, 214, 120) },
    StrokeSoft = { Color.BrassDeep, Color3.fromRGB(220, 180, 90) },
    Primary = { Color.Burgundy, Color3.fromRGB(150, 30, 60) },
    PrimaryHi = { Color3.fromRGB(122, 40, 60), Color3.fromRGB(190, 40, 80) },
    Secondary = { Color.Emerald, Color3.fromRGB(20, 110, 90) },
    SecondaryHi = { Color.EmeraldBright, Color3.fromRGB(30, 150, 120) },
    Gold = { Color.Brass, Color3.fromRGB(255, 214, 120) },
    GoldHi = { Color.BrassBright, Color3.fromRGB(255, 236, 170) },
    Danger = { Color.Danger, Color3.fromRGB(230, 60, 80) },
    Success = { Color.Success, Color3.fromRGB(80, 230, 150) },
    Dim = { Color3.fromRGB(8, 8, 10), Color3.fromRGB(0, 0, 0) },
    OnGold = { Color.Charcoal, Color3.fromRGB(0, 0, 0) },
    Ice = { Color3.fromRGB(22, 92, 214), Color3.fromRGB(10, 60, 190) },
    IceHi = { Color3.fromRGB(44, 124, 246), Color3.fromRGB(30, 90, 230) },
    OnIce = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255) }
};
u1.Tokens = u208;
local u209 = {};

function u1.color(p210) -- Line: 940
    -- upvalues: u208 (copy), u1 (copy)
    local v211 = u208[p210];

    if not v211 then
        return p210;
    end;

    if u1.HighContrast then
        return v211[2];
    end;

    return v211[1];
end;

function u1.hex(p212) -- Line: 950
    -- upvalues: u1 (copy)
    local v213 = u1.color(p212);

    return typeof(v213) ~= "Color3" and "#FFFFFF" or "#" .. v213:ToHex():upper();
end;

function u1.paint(u214, p215, p216) -- Line: 958
    -- upvalues: u209 (copy), u1 (copy)
    if typeof(p216) == "Color3" then
        local v217 = u209[u214];

        if v217 then
            v217[p215] = nil;
        end;

        u214[p215] = p216;

        return u214;
    end;

    local v218 = u209[u214];

    if not v218 then
        v218 = {};
        u209[u214] = v218;
        u214.Destroying:Once(function() -- Line: 972
            -- upvalues: u209 (ref), u214 (copy)
            u209[u214] = nil;
        end);
    end;

    v218[p215] = p216;
    u214[p215] = u1.color(p216);

    return u214;
end;

function u1.SetHighContrast(p219) -- Line: 981
    -- upvalues: u1 (copy), u209 (copy)
    if u1.HighContrast == p219 then
        return;
    end;

    u1.HighContrast = p219;

    for i, v in u209 do
        if i.Parent then
            local u220 = i;

            for i2, v2 in v do
                pcall(function() -- Line: 989
                    -- upvalues: u220 (copy), i2 (copy), u1 (ref), v2 (copy)
                    u220[i2] = u1.color(v2);
                end);
            end;
        end;
    end;
end;

local u221 = {
    Children = true,
    Paint = true
};

function u1.new(p222, p223, p224) -- Line: 1000
    -- upvalues: u1 (copy), u221 (copy)
    local Instance_new_ret = Instance.new(p222);
    local v225 = nil;

    if p223 then
        for i, v in p223 do
            if i == "Parent" then
                v225 = v;
            elseif i == "Paint" then
                for i2, v2 in v do
                    u1.paint(Instance_new_ret, i2, v2);
                end;
            elseif not u221[i] then
                Instance_new_ret[i] = v;
            end;
        end;
    end;

    if p224 then
        for i, v in p224 do
            if typeof(i) == "string" and typeof(v) == "Instance" then
                v.Name = i;
            end;

            if typeof(v) == "Instance" then
                v.Parent = Instance_new_ret;
            end;
        end;
    end;

    if v225 then
        Instance_new_ret.Parent = v225;
    end;

    return Instance_new_ret;
end;

local new = u1.new;

function u1.corner(p226) -- Line: 1033
    -- upvalues: new (copy), UITheme (copy)
    return new("UICorner", {
        CornerRadius = p226 or UITheme.Radius.Medium
    });
end;

function u1.stroke(p227, p228, p229) -- Line: 1037
    -- upvalues: new (copy)
    return new("UIStroke", {
        Thickness = p228 or 1.5,
        Transparency = p229 or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Paint = {
            Color = p227 or "Stroke"
        }
    });
end;

function u1.pad(p230, p231, p232, p233) -- Line: 1041
    -- upvalues: new (copy)
    local v234 = p230 or 12;

    return new("UIPadding", {
        PaddingTop = UDim.new(0, v234),
        PaddingRight = UDim.new(0, p231 or v234),
        PaddingBottom = UDim.new(0, p232 or v234),
        PaddingLeft = UDim.new(0, p233 or (p231 or v234))
    });
end;

function u1.list(p235, p236, p237, p238) -- Line: 1046
    -- upvalues: new (copy)
    return new("UIListLayout", {
        FillDirection = p235 or Enum.FillDirection.Vertical,
        Padding = UDim.new(0, p236 or 8),
        HorizontalAlignment = p237 or Enum.HorizontalAlignment.Left,
        VerticalAlignment = p238 or Enum.VerticalAlignment.Top,
        SortOrder = Enum.SortOrder.LayoutOrder
    });
end;

function u1.grid(p239, p240, p241) -- Line: 1056
    -- upvalues: new (copy), u1 (copy)
    local v242 = new("UIGridLayout", {
        CellSize = p239,
        CellPadding = UDim2.fromOffset(p240 or 10, p240 or 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = p241 or Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center
    });
    u1.touchGrid(v242);

    return v242;
end;

function u1.gradient(p243, p244, p245, p246, p247) -- Line: 1065
    -- upvalues: new (copy)
    local v248 = new("UIGradient", {
        Rotation = p245 or 90
    });
    v248.Color = ColorSequence.new(p243, p244 or p243);

    if p246 or p247 then
        v248.Transparency = NumberSequence.new(p246 or 0, p247 or 0);
    end;

    return v248;
end;

function u1.sizeLimit(p249, p250) -- Line: 1074
    -- upvalues: new (copy)
    return new("UISizeConstraint", {
        MinSize = p249 or Vector2.zero,
        MaxSize = p250 or Vector2.new((1 / 0), (1 / 0))
    });
end;

function u1.text(p251) -- Line: 1079
    -- upvalues: UITheme (copy), new (copy), u1 (copy)
    local v252 = {
        BackgroundTransparency = 1,
        FontFace = UITheme.Font[p251.Font or "Body"],
        TextSize = math.min(p251.Size or UITheme.Text.Body, 100),
        Text = p251.Text or "",
        TextWrapped = p251.Wrap ~= false,
        RichText = p251.Rich == true,
        TextXAlignment = p251.X or Enum.TextXAlignment.Left,
        TextYAlignment = p251.Y or Enum.TextYAlignment.Center,
        Size = p251.Dim or UDim2.new(1, 0, 0, (math.floor((p251.Size or UITheme.Text.Body) * 1.35))),
        AutomaticSize = p251.Auto or Enum.AutomaticSize.None,
        LayoutOrder = p251.Order or 0,
        Position = p251.Pos or UDim2.new(),
        AnchorPoint = p251.Anchor or Vector2.zero,
        TextTruncate = p251.Truncate and Enum.TextTruncate.AtEnd or Enum.TextTruncate.None,
        Name = p251.Name or "Text",
        ZIndex = p251.Z or 1,
        Paint = {
            TextColor3 = p251.Color or "Text"
        },
        Parent = p251.Parent
    };
    local v253 = new("TextLabel", v252);

    if v252.FontFace.Family == UITheme.Font.Body.Family then
        v253:SetAttribute("BodyText", true);
    end;

    u1.minText(v253, v252.TextSize);

    if p251.Scaled then
        v253.TextScaled = true;
        local v254 = new("UITextSizeConstraint", {
            MaxTextSize = math.min(p251.Size or 18, 100),
            MinTextSize = p251.MinSize or 12,
            Parent = v253
        });
        local v255 = v254:GetAttribute("DesignMin") or v254.MinTextSize;
        v254:SetAttribute("DesignMin", v255);
        local math_max_ret = math.max(v255, u1.MinText);
        local math_min_ret = math.min(100, math_max_ret);

        if v254.MaxTextSize < math_min_ret then
            v254.MaxTextSize = math_min_ret;
        end;

        v254.MinTextSize = math_min_ret;
    end;

    return v253;
end;

function u1.Reduced() -- Line: 1114
    -- upvalues: u1 (copy), GuiService (copy)
    local Ctx = u1.Ctx;
    local v256 = Ctx and Ctx.Settings and Ctx.Settings.Get();

    if v256 then
        v256 = v256.ReducedMotion;
    end;

    local success, result = pcall(function() -- Line: 1118
        -- upvalues: GuiService (ref)
        return GuiService.ReducedMotionEnabled;
    end);

    if v256 == true then
        success = true;
    elseif success then
        success = result == true;
    end;

    return success;
end;

local u257 = {
    Position = true,
    Size = true,
    Rotation = true,
    AnchorPoint = true
};

function u1.tween(p258, p259, p260, p261, p262) -- Line: 1127
    -- upvalues: u1 (copy), u257 (copy), TweenService (copy), UITheme (copy)
    if not (p258 and p258.Parent) then
        return nil;
    end;

    if u1.Reduced() then
        p260 = {};

        for i, v in p260 do
            if u257[i] or p258:IsA("UIScale") and i == "Scale" then
                p258[i] = v;
            else
                p260[i] = v;
            end;
        end;

        p259 = math.min(p259, 0.15);

        if next(p260) == nil then
            return nil;
        end;
    end;

    local v263 = TweenService:Create(p258, TweenInfo.new(p259, p261 or UITheme.Motion.EaseOut, p262 or Enum.EasingDirection.Out), p260);
    v263:Play();

    return v263;
end;

function u1.sound(p264) -- Line: 1151
    -- upvalues: u1 (copy)
    local Ctx = u1.Ctx;

    if Ctx and (Ctx.Audio and Ctx.Audio.PlayUI) then
        pcall(Ctx.Audio.PlayUI, Ctx.Audio, p264);
    end;
end;

local u265 = new("Frame", {
    Name = "SelectionRing",
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1)
}, { new("UICorner", {
        CornerRadius = UITheme.Radius.Medium
    }), new("UIStroke", {
        Thickness = 3,
        Color = Color.BrassBright,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    }) });
u1.SelectionRing = u265;

function u1.decoCorners(p266, p267, p268, p269) -- Line: 1167
    -- upvalues: new (copy)
    local v270 = p267 or 6;

    for i, v in {
        {
            Vector2.new(0, 0),
            UDim2.fromOffset(v270, v270),
            1,
            1
        },
        {
            Vector2.new(1, 0),
            UDim2.new(1, -v270, 0, v270),
            -1,
            1
        },
        {
            Vector2.new(0, 1),
            UDim2.new(0, v270, 1, -v270),
            1,
            -1
        },
        {
            Vector2.new(1, 1),
            UDim2.new(1, -v270, 1, -v270),
            -1,
            -1
        }
    } do
        local v271 = new("Frame", {
            BackgroundTransparency = 1,
            Name = "Deco" .. i,
            AnchorPoint = v[1],
            Position = v[2],
            Size = UDim2.fromOffset(22, 22),
            ZIndex = p269 or 2,
            Parent = p266
        });
        local v272 = v[3] > 0 and 0 or 1;
        local v273 = v[4] > 0 and 0 or 1;
        new("Frame", {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(v272, v273),
            Position = UDim2.fromScale(v272, v273),
            Size = UDim2.fromOffset(22, 2),
            ZIndex = p269 or 2,
            Paint = {
                BackgroundColor3 = p268 or "Accent"
            },
            Parent = v271
        });
        new("Frame", {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(v272, v273),
            Position = UDim2.fromScale(v272, v273),
            Size = UDim2.fromOffset(2, 22),
            ZIndex = p269 or 2,
            Paint = {
                BackgroundColor3 = p268 or "Accent"
            },
            Parent = v271
        });
        new("Frame", {
            BorderSizePixel = 0,
            Rotation = 45,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(v272 == 0 and 8 or 14, v273 == 0 and 8 or 14),
            Size = UDim2.fromOffset(5, 5),
            ZIndex = p269 or 2,
            Paint = {
                BackgroundColor3 = p268 or "Accent"
            },
            Parent = v271
        });
    end;
end;

function u1.sunburst(p274, p275, p276, p277, p278) -- Line: 1186
    -- upvalues: new (copy)
    local v279 = new("Frame", {
        Name = "Sunburst",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = p278 or 0,
        Parent = p274
    });
    v279:SetAttribute("ClipIntended", true);

    for i = 1, p275 do
        local v280 = (i - 1) * (160 / math.max(1, p275 - 1)) + -80;
        new("Frame", {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            Size = UDim2.new(0, 2, 0.95, 0),
            Rotation = v280,
            BackgroundTransparency = p277 or 0.75,
            ZIndex = p278 or 0,
            Paint = {
                BackgroundColor3 = p276 or "Accent"
            },
            Parent = v279
        });
        local _ = i;
    end;

    return v279;
end;

function u1.divider(p281, p282) -- Line: 1200
    -- upvalues: new (copy)
    local v283 = new("Frame", {
        Name = "Divider",
        BackgroundTransparency = 1,
        Size = UDim2.new(p282 or 1, 0, 0, 14),
        LayoutOrder = p281 or 0
    });
    new("Frame", {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.new(0.5, -12, 0, 1),
        Paint = {
            BackgroundColor3 = "StrokeSoft"
        },
        Parent = v283
    });
    new("Frame", {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Size = UDim2.new(0.5, -12, 0, 1),
        Paint = {
            BackgroundColor3 = "StrokeSoft"
        },
        Parent = v283
    });
    new("Frame", {
        BorderSizePixel = 0,
        Rotation = 45,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(8, 8),
        Paint = {
            BackgroundColor3 = "Accent"
        },
        Parent = v283
    });

    return v283;
end;

function u1.panel(p284) -- Line: 1209
    -- upvalues: new (copy), u1 (copy), UITheme (copy)
    local v285 = new("Frame", {
        BorderSizePixel = 0,
        Name = p284.Name or "Panel",
        Size = p284.Size or UDim2.fromScale(1, 1),
        Position = p284.Pos or UDim2.new(),
        AnchorPoint = p284.Anchor or Vector2.zero,
        LayoutOrder = p284.Order or 0,
        BackgroundTransparency = p284.Transparency or 0,
        ZIndex = p284.Z or 1,
        AutomaticSize = p284.Auto or Enum.AutomaticSize.None,
        ClipsDescendants = p284.Clip == true,
        Paint = {
            BackgroundColor3 = p284.Color or "Panel"
        },
        Parent = p284.Parent
    }, { u1.corner(p284.Radius or UITheme.Radius.Large), u1.stroke(p284.Stroke or "Stroke", p284.StrokeThickness or 1.5, p284.StrokeTransparency or 0.15) });

    if p284.Sheen ~= false then
        new("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(190, 190, 190)),
            Parent = v285
        });
    end;

    if p284.Deco then
        u1.decoCorners(v285, 7, p284.DecoToken, (p284.Z or 1) + 1);
    end;

    return v285;
end;

function u1.body(p286, p287) -- Line: 1234
    -- upvalues: new (copy)
    return new("Frame", {
        Name = "Body",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ZIndex = p287 or p286.ZIndex,
        Parent = p286
    });
end;

function u1.isOutside(p288, p289) -- Line: 1248
    local AbsolutePosition = p288.AbsolutePosition;
    local AbsoluteSize = p288.AbsoluteSize;

    return (p289.X < AbsolutePosition.X - 24 or (p289.X > AbsolutePosition.X + AbsoluteSize.X + 24 or p289.Y < AbsolutePosition.Y - 24)) and true or p289.Y > AbsolutePosition.Y + AbsoluteSize.Y + 24;
end;

function u1.onPressOutside(p290, u291, u292) -- Line: 1255
    -- upvalues: u1 (copy)
    local UserInputService = game:GetService("UserInputService");
    local u293 = nil;
    p290.InputBegan:Connect(function(u294) -- Line: 1258
        -- upvalues: u293 (ref), u291 (copy), u1 (ref), UserInputService (copy), u292 (copy)
        local UserInputType = u294.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        if u293 then
            u293:Disconnect();
            u293 = nil;
        end;

        if u294.UserInputState ~= Enum.UserInputState.Begin then
            return;
        end;

        local u295 = u291();

        if not (u295 and u1.isOutside(u295, u294.Position)) then
            return;
        end;

        u293 = UserInputService.InputEnded:Connect(function(p296) -- Line: 1275
            -- upvalues: UserInputType (copy), u294 (copy), u293 (ref), u291 (ref), u295 (copy), u1 (ref), u292 (ref)
            if p296.UserInputType ~= UserInputType or UserInputType == Enum.UserInputType.Touch and p296 ~= u294 then
                return;
            end;

            if u293 then
                u293:Disconnect();
                u293 = nil;
            end;

            if p296.UserInputState == Enum.UserInputState.End and (u291() == u295 and u1.isOutside(u295, p296.Position)) then
                u292();
            end;
        end);
    end);
end;

local u297 = {
    Primary = {
        Bg = "Primary",
        BgHi = "PrimaryHi",
        Text = "Text",
        Stroke = "Accent"
    },
    Secondary = {
        Bg = "Secondary",
        BgHi = "SecondaryHi",
        Text = "Text",
        Stroke = "StrokeSoft"
    },
    Gold = {
        Bg = "Gold",
        BgHi = "GoldHi",
        Text = "OnGold",
        Stroke = "AccentBright"
    },
    Ice = {
        Bg = "Ice",
        BgHi = "IceHi",
        Text = "OnIce",
        Stroke = "OnIce"
    },
    Ghost = {
        Bg = "PanelLift",
        BgHi = "PanelHi",
        Text = "Text",
        Stroke = "StrokeSoft"
    },
    Danger = {
        Bg = "Danger",
        BgHi = "Danger",
        Text = "Text",
        Stroke = "Text"
    },
    Owned = {
        Bg = "Panel",
        BgHi = "PanelLift",
        Text = "AccentBright",
        Stroke = "Accent"
    }
};

function u1.button(u298) -- Line: 1304
    -- upvalues: u297 (copy), new (copy), u265 (copy), u1 (copy), UITheme (copy)
    local u299 = u297[u298.Style or "Primary"];
    local u300 = new("TextButton", {
        AutoButtonColor = false,
        BorderSizePixel = 0,
        Text = "",
        Selectable = true,
        Name = u298.Name or "Button",
        Size = u298.Size or UDim2.fromOffset(200, 56),
        Position = u298.Pos or UDim2.new(),
        AnchorPoint = u298.Anchor or Vector2.zero,
        LayoutOrder = u298.Order or 0,
        SelectionImageObject = u265,
        ZIndex = u298.Z or 1,
        Paint = {
            BackgroundColor3 = u299.Bg
        },
        Parent = u298.Parent
    }, {
        u1.corner(u298.Radius or UITheme.Radius.Medium),
        u1.stroke(u299.Stroke, 1.5, 0.1),
        new("UIScale", {
            Name = "PressScale",
            Scale = 1
        }),
        new("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(200, 200, 200))
        })
    });
    u300:SetAttribute("Style", u298.Style or "Primary");
    local u301 = new("TextLabel", {
        Name = "Label",
        BackgroundTransparency = 1,
        TextWrapped = true,
        Size = UDim2.new(1, -16, 1, 0),
        Position = UDim2.fromOffset(8, 0),
        FontFace = UITheme.Font[u298.Font or "BodyBold"],
        TextSize = math.min(u298.TextSize or 18, 100),
        Text = u298.Text or "",
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = (u298.Z or 1) + 1,
        Paint = {
            TextColor3 = u299.Text
        },
        Parent = u300
    });

    if u298.Icon then
        u301.Text = u298.Icon .. "  " .. (u298.Text or "");
    end;

    u1.minText(u301, u301.TextSize);

    if u298.Glyph then
        u1.setButtonIcon(u300, u298.Glyph, u298.GlyphToken);
    end;

    if not u298.NoMinTouch then
        local v302 = {
            Name = "TouchMin"
        };
        local v303;

        if u300 then
            v303 = u300.Parent;
        else
            v303 = u300;
        end;

        local v304;

        if v303 and v303:FindFirstChildOfClass("UIGridLayout") then
            v304 = Vector2.zero;
        else
            v304 = Vector2.new(u1.MinTouch, u1.MinTouch);
        end;

        v302.MinSize = v304;
        v302.Parent = u300;
        local u305 = new("UISizeConstraint", v302);
        u300:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 1334
            -- upvalues: u305 (copy), u300 (copy), u1 (ref)
            local v306 = u300;

            if v306 then
                v306 = v306.Parent;
            end;

            local v307;

            if v306 and v306:FindFirstChildOfClass("UIGridLayout") then
                v307 = Vector2.zero;
            else
                v307 = Vector2.new(u1.MinTouch, u1.MinTouch);
            end;

            u305.MinSize = v307;
        end);
    end;

    local u308 = false;

    local function refresh() -- Line: 1339
        -- upvalues: u297 (ref), u300 (copy), u299 (copy), u1 (ref), u308 (ref), u301 (copy)
        local v309 = u297[u300:GetAttribute("Style")] or u299;
        local v310 = u300:GetAttribute("Disabled") == true;
        local v311;

        if u308 and not v310 then
            v311 = v309.BgHi;
        else
            v311 = v309.Bg;
        end;

        u1.paint(u300, "BackgroundColor3", v311);
        local v312 = tonumber(u300:GetAttribute("See")) or 0;
        u300.BackgroundTransparency = math.max(v310 and 0.55 or 0, v312);
        u301.TextTransparency = v310 and 0.45 or 0;
    end;

    u300.MouseEnter:Connect(function() -- Line: 1346
        -- upvalues: u308 (ref), refresh (copy), u300 (copy), u1 (ref), UITheme (ref)
        u308 = true;
        refresh();

        if u300:GetAttribute("Disabled") ~= true then
            u1.tween(u300.PressScale, UITheme.Motion.Hover, {
                Scale = 1.04
            });
            u1.sound("Hover");
        end;
    end);
    u300.MouseLeave:Connect(function() -- Line: 1354
        -- upvalues: u308 (ref), refresh (copy), u1 (ref), u300 (copy), UITheme (ref)
        u308 = false;
        refresh();
        u1.tween(u300.PressScale, UITheme.Motion.Hover, {
            Scale = 1
        });
    end);
    u300.SelectionGained:Connect(function() -- Line: 1359
        -- upvalues: u308 (ref), refresh (copy), u1 (ref), u300 (copy), UITheme (ref)
        u308 = true;
        refresh();
        u1.tween(u300.PressScale, UITheme.Motion.Hover, {
            Scale = 1.04
        });
    end);
    u300.SelectionLost:Connect(function() -- Line: 1364
        -- upvalues: u308 (ref), refresh (copy), u1 (ref), u300 (copy), UITheme (ref)
        u308 = false;
        refresh();
        u1.tween(u300.PressScale, UITheme.Motion.Hover, {
            Scale = 1
        });
    end);
    u300.MouseButton1Down:Connect(function() -- Line: 1369
        -- upvalues: u1 (ref), u300 (copy), UITheme (ref)
        u1.tween(u300.PressScale, UITheme.Motion.Press, {
            Scale = 0.96
        });
    end);
    u300.MouseButton1Up:Connect(function() -- Line: 1372
        -- upvalues: u1 (ref), u300 (copy), UITheme (ref), u308 (ref)
        u1.tween(u300.PressScale, UITheme.Motion.Hover, {
            Scale = u308 and 1.04 or 1
        }, UITheme.Motion.EaseBack);
    end);
    u300.Activated:Connect(function() -- Line: 1375
        -- upvalues: u300 (copy), u298 (copy), u1 (ref)
        if u300:GetAttribute("Disabled") == true then
            return;
        end;

        if u298.Sound ~= false then
            u1.sound(u298.Sound or "Click");
        end;

        if u298.OnClick then
            task.spawn(u298.OnClick, u300);
        end;
    end);
    u300:GetAttributeChangedSignal("Disabled"):Connect(refresh);
    u300:GetAttributeChangedSignal("Style"):Connect(refresh);

    if u298.Disabled then
        u300:SetAttribute("Disabled", true);
    end;

    refresh();

    return u300;
end;

function u1.setEnabled(p313, p314) -- Line: 1395
    p313:SetAttribute("Disabled", not p314);
end;

function u1.pulse(p315, p316, u317) -- Line: 1402
    -- upvalues: new (copy), u1 (copy), UITheme (copy)
    local u318 = new("Frame", {
        Name = "PulseRing",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        ZIndex = p315.ZIndex,
        Parent = p315
    }, { u1.corner(UITheme.Radius.Medium), u1.stroke(p316 or "AccentBright", 3, 0.2) });
    local u319 = u318:FindFirstChildOfClass("UIStroke");
    local u320 = new("UIScale", {
        Scale = 1,
        Parent = u318
    });
    local u321 = true;
    task.spawn(function() -- Line: 1411
        -- upvalues: u317 (copy), u321 (ref), u318 (copy), u1 (ref), u320 (copy), u319 (copy)
        local v322 = (u317 or 1.4) / 2;

        while u321 and u318.Parent do
            if u1.Reduced() then
                u320.Scale = 1;
                u319.Transparency = 0.15;
                task.wait(0.5);
            else
                u320.Scale = 1;
                u319.Transparency = 0.1;
                u1.tween(u320, v322 * 2, {
                    Scale = 1.07
                }, Enum.EasingStyle.Sine);
                u1.tween(u319, v322 * 2, {
                    Transparency = 1
                }, Enum.EasingStyle.Sine);
                task.wait(v322 * 2 + 0.15);
            end;
        end;
    end);

    return function() -- Line: 1425
        -- upvalues: u321 (ref), u318 (copy)
        u321 = false;
        u318:Destroy();
    end;
end;

function u1.setButtonText(p323, p324) -- Line: 1431
    p323.Label.Text = p324;
end;

function u1.setStyle(p325, p326) -- Line: 1435
    -- upvalues: u297 (copy), u1 (copy)
    local Attribute = p325:GetAttribute("Style");
    p325:SetAttribute("Style", p326);
    local v327 = u297[p326];

    if v327 then
        u1.paint(p325.Label, "TextColor3", v327.Text);
        local v328 = p325:FindFirstChildOfClass("UIStroke");

        if v328 then
            u1.paint(v328, "Color", v327.Stroke);
        end;
    end;

    local Attribute2 = p325:GetAttribute("Glyph");

    if Attribute2 and not p325:GetAttribute("GlyphToken") and Attribute == "Gold" ~= (p326 == "Gold") then
        u1.setButtonIcon(p325, Attribute2);
    end;
end;

function u1.iconButton(p329) -- Line: 1454
    -- upvalues: u1 (copy), UITheme (copy)
    return u1.button({
        Text = p329.Text or "X",
        Style = p329.Style or "Ghost",
        Size = p329.Size or UDim2.fromOffset(56, 56),
        Pos = p329.Pos,
        Anchor = p329.Anchor,
        OnClick = p329.OnClick,
        Order = p329.Order,
        Radius = UITheme.Radius.Pill,
        TextSize = p329.TextSize or 22,
        Parent = p329.Parent,
        Name = p329.Name,
        Z = p329.Z
    });
end;

function u1.cashPlus(u330) -- Line: 1464
    -- upvalues: new (copy), u1 (copy), UITheme (copy)
    local v331 = u330.Z or 3;
    local v332 = new("Frame", {
        Name = "BuyCashSlot",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(30, 30),
        LayoutOrder = u330.Order or 3,
        ZIndex = v331,
        Parent = u330.Parent
    });
    local u333 = u1.button({
        Name = "BuyCash",
        Text = "",
        Style = "Gold",
        NoMinTouch = true,
        Anchor = Vector2.new(0.5, 0.5),
        Pos = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(30, 30),
        Radius = UITheme.Radius.Pill,
        Parent = v332,
        Z = v331,
        OnClick = u330.OnClick
    });

    for _, v in { { 14, 3 }, { 3, 14 } } do
        new("Frame", {
            Name = "Plus",
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(v[1], v[2]),
            ZIndex = v331 + 1,
            Paint = {
                BackgroundColor3 = "OnGold"
            },
            Parent = u333
        }, { u1.corner(UITheme.Radius.Pill) });
    end;

    local v334 = new("TextButton", {
        Name = "Hit",
        Text = "",
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Selectable = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        ZIndex = v331 + 2,
        Parent = u333
    }, { new("UISizeConstraint", {
            Name = "TouchMin",
            MinSize = Vector2.new(u1.MinTouch, u1.MinTouch)
        }) });
    v334.MouseButton1Down:Connect(function() -- Line: 1474
        -- upvalues: u1 (ref), u333 (copy), UITheme (ref)
        u1.tween(u333.PressScale, UITheme.Motion.Press, {
            Scale = 0.96
        });
    end);
    v334.MouseButton1Up:Connect(function() -- Line: 1477
        -- upvalues: u1 (ref), u333 (copy), UITheme (ref)
        u1.tween(u333.PressScale, UITheme.Motion.Hover, {
            Scale = 1
        }, UITheme.Motion.EaseBack);
    end);
    v334.Activated:Connect(function() -- Line: 1480
        -- upvalues: u1 (ref), u330 (copy)
        u1.sound("Click");
        task.spawn(u330.OnClick);
    end);

    return u333;
end;

function u1.chip(p335, p336, p337) -- Line: 1488
    -- upvalues: new (copy), u1 (copy), UITheme (copy)
    local v338 = p337 or {};
    local v339 = new("Frame", {
        BorderSizePixel = 0,
        BackgroundTransparency = 0.15,
        Name = v338.Name or "Chip",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, v338.Height or 26),
        LayoutOrder = v338.Order or 0,
        Position = v338.Pos or UDim2.new(),
        AnchorPoint = v338.Anchor or Vector2.zero,
        ZIndex = v338.Z or 1,
        Paint = {
            BackgroundColor3 = p336 or "PanelHi"
        },
        Parent = v338.Parent
    }, { u1.corner(UITheme.Radius.Pill), u1.pad(0, 12, 0, 12) });
    u1.text({
        Font = "BodyBold",
        Wrap = false,
        Name = "Label",
        Text = p335,
        Size = v338.TextSize or 15,
        Dim = UDim2.new(0, 0, 1, 0),
        Auto = Enum.AutomaticSize.X,
        Color = v338.TextToken or "Text",
        Parent = v339,
        Z = (v338.Z or 1) + 1
    });

    return v339;
end;

function u1.setChip(p340, p341, p342, p343) -- Line: 1502
    -- upvalues: u1 (copy)
    p340.Label.Text = p341;

    if p342 then
        u1.paint(p340, "BackgroundColor3", p342);
    end;

    if p343 then
        u1.paint(p340.Label, "TextColor3", p343);
    end;
end;

function u1.nudgesDue(p344) -- Line: 1517
    return p344 < 0.4 and 0 or math.floor((p344 - 0.4) / 0.06 + 1e-6) + 1;
end;

local u345 = nil;

function u1.releaseNudge(p346) -- Line: 1522
    -- upvalues: u345 (ref)
    if u345 and (p346 == nil or u345.Key == p346) then
        u345 = nil;
    end;
end;

game:GetService("UserInputService").InputEnded:Connect(function(p347) -- Line: 1527
    -- upvalues: u1 (copy)
    u1.releaseNudge(p347.KeyCode);
end);
game:GetService("UserInputService").GamepadDisconnected:Connect(function() -- Line: 1530
    -- upvalues: u1 (copy)
    u1.releaseNudge();
end);
game:GetService("UserInputService").WindowFocusReleased:Connect(function() -- Line: 1533
    -- upvalues: u1 (copy)
    u1.releaseNudge();
end);

function u1.holdNudge(p348, p349, p350, p351) -- Line: 1537
    -- upvalues: u345 (ref), u1 (copy)
    local v352;

    if p351 then
        v352 = p351.clock;
    else
        v352 = os.clock;
    end;

    local v353;

    if p351 then
        v353 = p351.wait;
    else
        v353 = task.wait;
    end;

    local v354 = {
        Key = p348
    };
    local v355 = v352();
    local v356 = 0;
    u345 = v354;

    while true do
        v353();

        if u345 ~= v354 then
            break;
        end;

        if not p349() then
            u345 = nil;

            return;
        end;

        local v357 = u1.nudgesDue(v352() - v355);

        if v356 < v357 then
            p350();
        else
            v357 = v356;
        end;

        v356 = v357;
    end;
end;

function u1.slider(u358) -- Line: 1561
    -- upvalues: new (copy), u1 (copy), u265 (copy), UITheme (copy), GuiService (copy)
    local u359 = u358.Min or 0;
    local u360 = u358.Max or 1;
    local u361 = u358.Step or 0.05;
    local u362 = u358.Value or u359;
    local v363 = new("Frame", {
        BackgroundTransparency = 1,
        Name = u358.Name or "Slider",
        Size = UDim2.new(u358.Width or 1, 0, 0, 64),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = u358.Order or 0
    });
    local Default = u358.Default;
    u1.list(Enum.FillDirection.Vertical, 6).Parent = v363;
    local v364 = new("Frame", {
        Name = "Head",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 24),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v363
    });
    local text = u1.text;
    local v365 = {
        Name = "Title",
        Size = 17,
        Font = "BodyMedium",
        Text = u358.Label or ""
    };
    local v366;

    if Default == nil then
        v366 = UDim2.new(0.6, 0, 0, 24);
    else
        v366 = UDim2.new(1, -160, 0, 24);
    end;

    v365.Dim = v366;
    v365.Auto = Enum.AutomaticSize.Y;
    v365.Parent = v364;
    text(v365);
    local text2 = u1.text;
    local v367 = {
        Name = "Value",
        Text = "",
        Size = 17,
        Font = "MonoBold",
        Color = "Accent",
        Wrap = false
    };
    local v368;

    if Default == nil then
        v368 = UDim2.new(0.4, 0, 0, 24);
    else
        v368 = UDim2.fromOffset(78, 24);
    end;

    v367.Dim = v368;
    v367.Anchor = Vector2.new(1, 0);
    v367.Pos = UDim2.fromScale(1, 0);
    v367.X = Enum.TextXAlignment.Right;
    v367.Parent = v364;
    local u369 = text2(v367);
    local u370 = new("TextButton", {
        Name = "Track",
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Selectable = true,
        Size = UDim2.new(1, 0, 0, 30),
        SelectionImageObject = u265,
        Parent = v363
    });
    u370.NextSelectionLeft = u370;
    u370.NextSelectionRight = u370;
    new("UISizeConstraint", {
        Name = "TouchMin",
        MinSize = Vector2.new(0, u1.MinTouch),
        Parent = u370
    }):SetAttribute("TouchAxis", "Y");
    local u371 = new("Frame", {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 19, 0.5, 0),
        Size = UDim2.new(1, -38, 0, 6),
        Paint = {
            BackgroundColor3 = "PanelHi"
        },
        Parent = u370
    }, { u1.corner(UITheme.Radius.Pill) });
    local u372 = new("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0, 1),
        Paint = {
            BackgroundColor3 = "Accent"
        },
        Parent = u371
    }, { u1.corner(UITheme.Radius.Pill) });
    local u373 = new("Frame", {
        Name = "Knob",
        BorderSizePixel = 0,
        Rotation = 45,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 19, 0.5, 0),
        Size = UDim2.fromOffset(24, 24),
        Paint = {
            BackgroundColor3 = "AccentBright"
        },
        Parent = u370
    }, { u1.stroke("Panel", 2, 0) });
    local u374 = nil;

    local function show() -- Line: 1590
        -- upvalues: u362 (ref), u359 (copy), u360 (copy), u372 (copy), u373 (copy), u369 (copy), u358 (copy), u374 (ref), Default (copy), GuiService (ref), u370 (copy)
        local v375 = (u362 - u359) / (u360 - u359);
        u372.Size = UDim2.fromScale(v375, 1);
        u373.Position = UDim2.new(v375, 19 - 38 * v375, 0.5, 0);
        local v376;

        if u358.Format then
            v376 = u358.Format(u362);
        else
            v376 = string.format("%d%%", (math.floor(u362 * 100 + 0.5)));
        end;

        u369.Text = v376;

        if u374 then
            local v377 = math.abs(u362 - Default) > (u360 - u359) * 0.0001;

            if not v377 and GuiService.SelectedObject == u374 then
                GuiService.SelectedObject = u370;
            end;

            u374.Visible = v377;
            local v378;

            if v377 then
                v378 = u374;
            else
                v378 = nil;
            end;

            u370.NextSelectionUp = v378;
        end;
    end;

    local function set(p379, p380) -- Line: 1604
        -- upvalues: u359 (copy), u361 (copy), u360 (copy), u362 (ref), show (copy), u358 (copy)
        local v381 = math.floor((p379 - u359) / u361 + 0.5) * u361 + u359;
        local math_clamp_ret = math.clamp(v381, u359, u360);

        if math.abs(math_clamp_ret - u362) < 1e-9 then
            return;
        end;

        u362 = math_clamp_ret;
        show();

        if p380 and u358.OnChanged then
            u358.OnChanged(u362);
        end;
    end;

    local u382 = false;
    local UserInputService = game:GetService("UserInputService");

    local function fromX(p383) -- Line: 1617
        -- upvalues: u371 (copy), u359 (copy), u360 (copy), u361 (copy), u362 (ref), show (copy), u358 (copy)
        local v384 = (p383 - u371.AbsolutePosition.X) / math.max(1, u371.AbsoluteSize.X);
        local v385 = (u359 + math.clamp(v384, 0, 1) * (u360 - u359) - u359) / u361 + 0.5;
        local v386 = math.floor(v385) * u361 + u359;
        local math_clamp_ret = math.clamp(v386, u359, u360);

        if math.abs(math_clamp_ret - u362) < 1e-9 then
            return;
        end;

        u362 = math_clamp_ret;
        show();

        if u358.OnChanged then
            u358.OnChanged(u362);
        end;
    end;

    u370.InputBegan:Connect(function(p387) -- Line: 1622
        -- upvalues: u382 (ref), u371 (copy), u359 (copy), u360 (copy), u361 (copy), u362 (ref), show (copy), u358 (copy)
        if p387.UserInputType == Enum.UserInputType.MouseButton1 or p387.UserInputType == Enum.UserInputType.Touch then
            u382 = true;
            local v388 = (p387.Position.X - u371.AbsolutePosition.X) / math.max(1, u371.AbsoluteSize.X);
            local v389 = (u359 + math.clamp(v388, 0, 1) * (u360 - u359) - u359) / u361 + 0.5;
            local v390 = math.floor(v389) * u361 + u359;
            local math_clamp_ret = math.clamp(v390, u359, u360);

            if math.abs(math_clamp_ret - u362) < 1e-9 then
                return;
            end;

            u362 = math_clamp_ret;
            show();

            if u358.OnChanged then
                u358.OnChanged(u362);
            end;
        end;
    end);
    UserInputService.InputChanged:Connect(function(p391) -- Line: 1628
        -- upvalues: u382 (ref), u371 (copy), u359 (copy), u360 (copy), u361 (copy), u362 (ref), show (copy), u358 (copy)
        if u382 and (p391.UserInputType == Enum.UserInputType.MouseMovement or p391.UserInputType == Enum.UserInputType.Touch) then
            local v392 = (p391.Position.X - u371.AbsolutePosition.X) / math.max(1, u371.AbsoluteSize.X);
            local v393 = (u359 + math.clamp(v392, 0, 1) * (u360 - u359) - u359) / u361 + 0.5;
            local v394 = math.floor(v393) * u361 + u359;
            local math_clamp_ret = math.clamp(v394, u359, u360);

            if math.abs(math_clamp_ret - u362) < 1e-9 then
                return;
            end;

            u362 = math_clamp_ret;
            show();

            if u358.OnChanged then
                u358.OnChanged(u362);
            end;
        end;
    end);
    UserInputService.InputEnded:Connect(function(p395) -- Line: 1633
        -- upvalues: u382 (ref)
        if p395.UserInputType == Enum.UserInputType.MouseButton1 or p395.UserInputType == Enum.UserInputType.Touch then
            u382 = false;
        end;
    end);
    UserInputService.InputBegan:Connect(function(p396) -- Line: 1639
        -- upvalues: GuiService (ref), u370 (copy), u358 (copy), u361 (copy), u362 (ref), u359 (copy), u360 (copy), show (copy), u1 (ref)
        if GuiService.SelectedObject ~= u370 then
            return;
        end;

        local KeyCode = p396.KeyCode;
        local u397 = u358.Nudge or u361;

        if KeyCode == Enum.KeyCode.DPadLeft or KeyCode == Enum.KeyCode.Left then
            u397 = -u397;
        elseif KeyCode ~= Enum.KeyCode.DPadRight and KeyCode ~= Enum.KeyCode.Right then
            return;
        end;

        local v398 = math.floor((u362 + u397 - u359) / u361 + 0.5) * u361 + u359;
        local math_clamp_ret = math.clamp(v398, u359, u360);

        if math.abs(math_clamp_ret - u362) >= 1e-9 then
            u362 = math_clamp_ret;
            show();

            if u358.OnChanged then
                u358.OnChanged(u362);
            end;
        end;

        if KeyCode == Enum.KeyCode.DPadLeft or KeyCode == Enum.KeyCode.DPadRight then
            u1.holdNudge(KeyCode, function() -- Line: 1654
                -- upvalues: GuiService (ref), u370 (ref)
                local v399;

                if GuiService.SelectedObject == u370 then
                    v399 = not GuiService.MenuIsOpen;
                else
                    v399 = false;
                end;

                return v399;
            end, function() -- Line: 1656
                -- upvalues: u362 (ref), u397 (ref), u359 (ref), u361 (ref), u360 (ref), show (ref), u358 (ref)
                local v400 = math.floor((u362 + u397 - u359) / u361 + 0.5) * u361 + u359;
                local math_clamp_ret2 = math.clamp(v400, u359, u360);

                if math.abs(math_clamp_ret2 - u362) < 1e-9 then
                    return;
                end;

                u362 = math_clamp_ret2;
                show();

                if u358.OnChanged then
                    u358.OnChanged(u362);
                end;
            end);
        end;
    end);

    if Default ~= nil then
        local u401 = new("UIScale", {
            Name = "PressScale",
            Scale = 1
        });
        local u402 = u1.stroke("StrokeSoft", 1.5, 0.1);
        local v403 = new("Frame", {
            Name = "Pill",
            BorderSizePixel = 0,
            ZIndex = 9,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, 0, 0, 26),
            Paint = {
                BackgroundColor3 = "PanelHi"
            }
        }, { u1.corner(UITheme.Radius.Pill), u402, u401 });
        local u404 = u1.text({
            Name = "Label",
            Text = "Reset",
            Size = 14,
            Font = "BodyBold",
            Color = "Text",
            Wrap = false,
            Z = 10,
            Dim = UDim2.fromScale(1, 1),
            X = Enum.TextXAlignment.Center,
            Parent = v403
        });
        local v405 = new("TextButton", {
            Name = "Reset",
            Text = "",
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Visible = false,
            Selectable = true,
            ZIndex = 9,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(0, -6, 0.5, 0),
            Size = UDim2.fromOffset(68, 26),
            SelectionImageObject = u265,
            Parent = u369
        }, { v403 });
        v405.NextSelectionDown = u370;
        new("UISizeConstraint", {
            Name = "TouchMin",
            MinSize = Vector2.new(0, u1.MinTouch),
            Parent = v405
        }):SetAttribute("TouchAxis", "Y");

        local function lit(p406) -- Line: 1677
            -- upvalues: u1 (ref), u402 (copy), u404 (copy)
            u1.paint(u402, "Color", p406 and "Accent" or "StrokeSoft");
            u1.paint(u404, "TextColor3", p406 and "AccentBright" or "Text");
        end;

        v405.MouseEnter:Connect(function() -- Line: 1681
            -- upvalues: u1 (ref), u402 (copy), u404 (copy)
            u1.paint(u402, "Color", "Accent");
            u1.paint(u404, "TextColor3", "AccentBright");
        end);
        v405.MouseLeave:Connect(function() -- Line: 1684
            -- upvalues: u1 (ref), u402 (copy), u404 (copy), u401 (copy)
            u1.paint(u402, "Color", "StrokeSoft");
            u1.paint(u404, "TextColor3", "Text");
            u401.Scale = 1;
        end);
        v405.SelectionGained:Connect(function() -- Line: 1688
            -- upvalues: u1 (ref), u402 (copy), u404 (copy)
            u1.paint(u402, "Color", "Accent");
            u1.paint(u404, "TextColor3", "AccentBright");
        end);
        v405.SelectionLost:Connect(function() -- Line: 1691
            -- upvalues: u1 (ref), u402 (copy), u404 (copy)
            u1.paint(u402, "Color", "StrokeSoft");
            u1.paint(u404, "TextColor3", "Text");
        end);
        v405.MouseButton1Down:Connect(function() -- Line: 1694
            -- upvalues: u1 (ref), u401 (copy), UITheme (ref)
            u1.tween(u401, UITheme.Motion.Press, {
                Scale = 0.94
            });
        end);
        v405.MouseButton1Up:Connect(function() -- Line: 1697
            -- upvalues: u1 (ref), u401 (copy), UITheme (ref)
            u1.tween(u401, UITheme.Motion.Hover, {
                Scale = 1
            }, UITheme.Motion.EaseBack);
        end);
        v405.Activated:Connect(function() -- Line: 1700
            -- upvalues: u1 (ref), u402 (copy), u404 (copy), u401 (copy), u362 (ref), Default (copy), u359 (copy), u360 (copy), show (copy), u358 (copy)
            u1.sound("Click");
            u1.paint(u402, "Color", "StrokeSoft");
            u1.paint(u404, "TextColor3", "Text");
            u401.Scale = 1;
            u362 = math.clamp(Default, u359, u360);
            show();

            if u358.OnChanged then
                u358.OnChanged(u362);
            end;
        end);
        u374 = v405;
    end;

    show();
    v363:SetAttribute("Kind", "Slider");

    return v363, function(p407) -- Line: 1714
        -- upvalues: u362 (ref), u359 (copy), u360 (copy), show (copy)
        u362 = math.clamp(p407, u359, u360);
        show();
    end;
end;

function u1.toggle(u408) -- Line: 1721
    -- upvalues: new (copy), u1 (copy), u265 (copy), UITheme (copy)
    local u409 = u408.Value == true;
    local v410 = new("Frame", {
        BackgroundTransparency = 1,
        Name = u408.Name or "Toggle",
        Size = UDim2.new(1, 0, 0, u408.Hint and 64 or 56),
        LayoutOrder = u408.Order or 0
    });
    u1.text({
        Size = 17,
        Font = "BodyMedium",
        Text = u408.Label or "",
        Dim = UDim2.new(1, -90, 0, 26),
        Pos = UDim2.fromOffset(0, u408.Hint and 4 or 15),
        Parent = v410
    });

    if u408.Hint then
        v410.AutomaticSize = Enum.AutomaticSize.Y;
        u1.text({
            Size = 14,
            Color = "TextDim",
            Text = u408.Hint,
            Dim = UDim2.new(1, -90, 0, 30),
            Auto = Enum.AutomaticSize.Y,
            Pos = UDim2.fromOffset(0, 30),
            Parent = v410
        });
    end;

    local u411 = new("TextButton", {
        Name = "Switch",
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        Selectable = true,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(76, 44),
        SelectionImageObject = u265,
        Paint = {
            BackgroundColor3 = "PanelHi"
        },
        Parent = v410
    }, { u1.corner(UITheme.Radius.Pill), u1.stroke("StrokeSoft", 1.5, 0.2), new("UISizeConstraint", {
            Name = "TouchMin",
            MinSize = Vector2.new(u1.MinTouch, u1.MinTouch)
        }) });
    local u412 = new("Frame", {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 5, 0.5, 0),
        Size = UDim2.fromOffset(34, 34),
        Paint = {
            BackgroundColor3 = "TextDim"
        },
        Parent = u411
    }, { u1.corner(UITheme.Radius.Pill) });
    local u413 = new("UIScale", {
        Name = "PressScale",
        Scale = 1,
        Parent = u411
    });
    u411.MouseButton1Down:Connect(function() -- Line: 1738
        -- upvalues: u1 (ref), u413 (copy), UITheme (ref)
        u1.tween(u413, UITheme.Motion.Press, {
            Scale = 0.93
        });
    end);
    u411.MouseButton1Up:Connect(function() -- Line: 1741
        -- upvalues: u1 (ref), u413 (copy), UITheme (ref)
        u1.tween(u413, UITheme.Motion.Hover, {
            Scale = 1
        }, UITheme.Motion.EaseBack);
    end);
    u411.MouseLeave:Connect(function() -- Line: 1744
        -- upvalues: u413 (copy)
        u413.Scale = 1;
    end);

    local function u416(p414) -- Line: 1747
        -- upvalues: u409 (ref), u1 (ref), u412 (copy), UITheme (ref), u411 (copy)
        local v415;

        if u409 then
            v415 = UDim2.new(1, -39, 0.5, 0);
        else
            v415 = UDim2.new(0, 5, 0.5, 0);
        end;

        if p414 then
            u1.tween(u412, UITheme.Motion.Close * 0.8, {
                Position = v415
            });
        else
            u412.Position = v415;
        end;

        u1.paint(u411, "BackgroundColor3", u409 and "Secondary" or "PanelHi");
        u1.paint(u412, "BackgroundColor3", u409 and "AccentBright" or "TextDim");
    end;

    u411.Activated:Connect(function() -- Line: 1757
        -- upvalues: u409 (ref), u416 (copy), u1 (ref), u408 (copy)
        u409 = not u409;
        u416(true);
        u1.sound("Click");

        if u408.OnChanged then
            u408.OnChanged(u409);
        end;
    end);
    local v417;

    if u409 then
        v417 = UDim2.new(1, -39, 0.5, 0);
    else
        v417 = UDim2.new(0, 5, 0.5, 0);
    end;

    u412.Position = v417;
    u1.paint(u411, "BackgroundColor3", u409 and "Secondary" or "PanelHi");
    u1.paint(u412, "BackgroundColor3", u409 and "AccentBright" or "TextDim");

    return v410, function(p418) -- Line: 1766
        -- upvalues: u409 (ref), u412 (copy), u1 (ref), u411 (copy)
        u409 = p418 == true;
        local v419;

        if u409 then
            v419 = UDim2.new(1, -39, 0.5, 0);
        else
            v419 = UDim2.new(0, 5, 0.5, 0);
        end;

        u412.Position = v419;
        u1.paint(u411, "BackgroundColor3", u409 and "Secondary" or "PanelHi");
        u1.paint(u412, "BackgroundColor3", u409 and "AccentBright" or "TextDim");
    end;
end;

function u1.segmented(u420) -- Line: 1773
    -- upvalues: new (copy), u1 (copy)
    local v421 = new("Frame", {
        BackgroundTransparency = 1,
        Name = u420.Name or "Segmented",
        Size = UDim2.new(1, 0, 0, u420.Label and 92 or 56),
        LayoutOrder = u420.Order or 0
    });

    if u420.Label then
        u1.text({
            Size = 17,
            Font = "BodyMedium",
            Text = u420.Label,
            Dim = UDim2.new(1, 0, 0, 26),
            Parent = v421
        });
    end;

    local v422 = new("Frame", {
        Name = "Row",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, u420.Label and 32 or 0),
        Size = UDim2.new(1, 0, 0, 56),
        Parent = v421
    }, { u1.list(Enum.FillDirection.Horizontal, 6) });
    local u423 = {};
    local Value = u420.Value;
    local v424 = #u420.Options;

    local function _() -- Line: 1784
        -- upvalues: u423 (copy), u1 (ref), Value (ref)
        for i, v in u423 do
            u1.setStyle(v, i == Value and "Gold" or "Ghost");
        end;
    end;

    for i, v in u420.Options do
        local v425 = u1.button({
            Style = "Ghost",
            TextSize = 16,
            Text = v.Text,
            Size = UDim2.new(1 / v424, 6 / v424 + -6, 1, 0),
            Order = i,
            Parent = v422,
            Name = "Opt_" .. v.Id,

            OnClick = function() -- Line: 1791, Name: OnClick
                -- upvalues: Value (ref), v (copy), u423 (copy), u1 (ref), u420 (copy)
                Value = v.Id;

                for i2, v2 in u423 do
                    u1.setStyle(v2, i2 == Value and "Gold" or "Ghost");
                end;

                if u420.OnChanged then
                    u420.OnChanged(v.Id);
                end;
            end
        });
        u423[v.Id] = v425;
    end;

    for i, v in u423 do
        u1.setStyle(v, i == Value and "Gold" or "Ghost");
    end;

    return v421, function(p426) -- Line: 1801
        -- upvalues: Value (ref), u423 (copy), u1 (ref)
        Value = p426;

        for i, v in u423 do
            u1.setStyle(v, i == Value and "Gold" or "Ghost");
        end;
    end, u423;
end;

function u1.scroll(p427) -- Line: 1807
    -- upvalues: new (copy)
    local v428 = new("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 6,
        ScrollBarImageTransparency = 0.2,
        Selectable = false,
        Name = p427.Name or "Scroll",
        Size = p427.Size or UDim2.fromScale(1, 1),
        Position = p427.Pos or UDim2.new(),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = p427.AutoCanvas or Enum.AutomaticSize.Y,
        ScrollingDirection = p427.Direction or Enum.ScrollingDirection.Y,
        LayoutOrder = p427.Order or 0,
        ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
        Paint = {
            ScrollBarImageColor3 = "Accent"
        },
        Parent = p427.Parent
    });

    if p427.Kind then
        v428:SetAttribute("ScrollKind", p427.Kind);
    end;

    return v428;
end;

function u1.ownCanvasY(u429, u430) -- Line: 1829
    u429.AutomaticCanvasSize = Enum.AutomaticSize.None;

    local function update() -- Line: 1831
        -- upvalues: u429 (copy), u430 (copy)
        local v431 = u429;
        local v432 = 1;

        while v431 and v431:IsA("GuiBase2d") do
            local v433 = v431:FindFirstChildOfClass("UIScale");

            if v433 then
                v432 = v432 * v433.Scale;
            end;

            v431 = v431.Parent;
        end;

        local v434 = u429:FindFirstChildOfClass("UIPadding");
        local v435 = not v434 and 0 or v434.PaddingTop.Offset + v434.PaddingBottom.Offset;
        local UDim2_fromOffset = UDim2.fromOffset;
        local v436 = u430.AbsoluteContentSize.Y / math.max(v432, 0.01) + v435;
        u429.CanvasSize = UDim2_fromOffset(0, (math.ceil(v436)));
    end;

    u430:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(update);
    u429.ChildAdded:Connect(function(p437) -- Line: 1845
        -- upvalues: update (copy)
        if p437:IsA("UIPadding") then
            task.defer(update);
        end;
    end);
    update();
end;

u1.Format = {};

function u1.Format.Number(p438) -- Line: 1855
    local math_floor_ret = math.floor((p438 or 0) + 0.5);
    local math_abs_ret = math.abs(math_floor_ret);
    local v439 = tostring(math_abs_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse();

    if v439:sub(1, 1) == "," then
        v439 = v439:sub(2);
    end;

    return (math_floor_ret < 0 and "-" or "") .. v439;
end;

function u1.Format.Time(p440) -- Line: 1864
    local math_floor_ret = math.floor((p440 or 0) + 0.5);
    local math_max_ret = math.max(0, math_floor_ret);

    return string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
end;

function u1.Format.Pct(p441, p442) -- Line: 1868
    return string.format("%." .. (p442 or 1) .. "f%%", p441 or 0);
end;

local u443 = {
    AltoSax = "ALTO",
    TenorSax = "TENOR",
    BariSax = "BARI",
    Trumpet = "TPT",
    Trombone = "TBN",
    BassTrombone = "B.TBN",
    Drums = "DRUMS",
    Brushes = "BRUSH",
    UprightBass = "BASS",
    ElectricBass = "E.BASS",
    Piano = "PIANO",
    EPiano = "E.PNO",
    Organ = "ORGAN",
    Accordion = "ACCRD",
    JazzGuitar = "GTR",
    Vibraphone = "VIBES",
    Clarinet = "CLAR",
    Flute = "FLUTE",
    Congas = "CONGA",
    Bongos = "BONGO",
    Tambourine = "TAMB",
    Shaker = "SHAKE",
    Cowbell = "BELL",
    Claves = "CLAVE",
    Cabasa = "CABASA",
    Maracas = "MARAC",
    Triangle = "TRI",
    Woodblock = "BLOCK"
};

local function instrumentDef(p444) -- Line: 1881
    -- upvalues: Shared (copy)
    local Get = require(Shared.Instruments).Get;
    local success, result = pcall(Get, p444);

    if success then
        return result;
    end;

    return nil;
end;

function u1.glyph(p445) -- Line: 1887
    -- upvalues: u443 (copy), Shared (copy)
    local v446 = u443[p445];

    if v446 then
        return v446;
    end;

    local Get = require(Shared.Instruments).Get;
    local success, result = pcall(Get, p445);

    if not success then
        result = nil;
    end;

    local string_upper = string.upper;
    local v447;

    if result then
        v447 = result.Name;
    else
        v447 = tostring(p445 or "?");
    end;

    return string_upper((string.sub(v447, 1, 5)));
end;

local function ringColor(p448) -- Line: 1897
    -- upvalues: Shared (copy)
    local Get = require(Shared.Instruments).Get;
    local success, result = pcall(Get, p448);

    if not success then
        result = nil;
    end;

    if result then
        result = result.Color;
    end;

    return (not result or result.R * 0.299 + result.G * 0.587 + result.B * 0.114 < 0.3) and "Accent" or result;
end;

function u1.instrumentBadge(p449, p450, p451) -- Line: 1907
    -- upvalues: new (copy), u1 (copy), UITheme (copy), Shared (copy)
    local v452 = p451 or 1;
    local v453 = new("Frame", {
        Name = "Badge",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = v452,
        Parent = p450
    });
    local v454 = {
        Name = "Disc",
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.8, 0.8),
        ZIndex = v452,
        Paint = {
            BackgroundColor3 = "PanelHi"
        },
        Parent = v453
    };
    local v455 = {};
    local v456 = new("UIAspectRatioConstraint", {
        AspectRatio = 1
    });
    local v457 = u1.corner(UITheme.Radius.Pill);
    local stroke = u1.stroke;
    local Get = require(Shared.Instruments).Get;
    local success, result = pcall(Get, p449);

    if not success then
        result = nil;
    end;

    if result then
        result = result.Color;
    end;

    v455[1], v455[2], v455[3], v455[4] = v456, v457, stroke((not result or result.R * 0.299 + result.G * 0.587 + result.B * 0.114 < 0.3) and "Accent" or result, 2.5, 0.05), u1.gradient(Color3.fromRGB(255, 255, 255), Color3.fromRGB(150, 150, 150), 120);
    local v458 = new("Frame", v454, v455);
    new("Frame", {
        Name = "Inner",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.8, 0.8),
        ZIndex = v452,
        Parent = v458
    }, { u1.corner(UITheme.Radius.Pill), u1.stroke("StrokeSoft", 1, 0.35) });
    new("Frame", {
        Name = "Diamond",
        BorderSizePixel = 0,
        Rotation = 45,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.27),
        Size = UDim2.fromOffset(6, 6),
        ZIndex = v452 + 1,
        Paint = {
            BackgroundColor3 = "Accent"
        },
        Parent = v458
    });
    u1.text({
        Name = "Monogram",
        Font = "Display",
        Size = 26,
        Color = "AccentBright",
        Scaled = true,
        MinSize = 12,
        Wrap = false,
        Text = u1.glyph(p449),
        Dim = UDim2.fromScale(0.9, 0.3),
        Anchor = Vector2.new(0.5, 0.5),
        Pos = UDim2.fromScale(0.5, 0.57),
        X = Enum.TextXAlignment.Center,
        Parent = v458,
        Z = v452 + 1
    });

    return v453;
end;

local function findModel(p459) -- Line: 1928
    -- upvalues: ReplicatedStorage (copy), Shared (copy)
    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Instruments");
    end;

    if not JBSAssets then
        return nil;
    end;

    local Get = require(Shared.Instruments).Get;
    local success, result = pcall(Get, p459);

    if not success then
        result = nil;
    end;

    local v460 = JBSAssets:FindFirstChild((tostring(p459))) or result and JBSAssets:FindFirstChild(result.Model);

    if v460 then
        result = v460;
    elseif result then
        if result.Family == "Piano" then
            result = JBSAssets:FindFirstChild("Piano");
        else
            result = false;
        end;
    end;

    if result and (result:IsA("Model") or result:IsA("BasePart")) then
        return result;
    end;

    return nil;
end;

local u461 = {
    AltoSax = {
        Yaw = -32,
        Pitch = 10,
        Stand = { "Body" },
        Front = { "Bell", "BellRim" }
    },
    Trumpet = {
        Yaw = 90,
        Pitch = 10,
        Level = { "BellPipe", "BellRim" }
    },
    Trombone = {
        Yaw = 90,
        Pitch = 24,
        Level = { "BellTube", "BellRim" }
    },
    Clarinet = {
        Yaw = 90,
        Pitch = 18,
        Level = { "UpperJoint", "BellRim" }
    },
    Flute = {
        Yaw = 0,
        Pitch = 28
    },
    Piano = {
        Yaw = -108,
        Pitch = 16
    },
    Drums = {
        Yaw = 14,
        Pitch = 12
    },
    UprightBass = {
        Yaw = 14,
        Pitch = 4,
        Stand = { "LowerBout", "UpperBout" }
    },
    ElectricBass = {
        Yaw = 0,
        Pitch = 4
    },
    JazzGuitar = {
        Yaw = 0,
        Pitch = 4
    },
    Vibraphone = {
        Yaw = 0,
        Pitch = 30
    },
    Congas = {
        Yaw = 0,
        Pitch = 20
    },
    Bongos = {
        Yaw = 0,
        Pitch = 24
    },
    Tambourine = {
        Yaw = 0,
        Pitch = 10
    },
    Shaker = {
        Yaw = 0,
        Pitch = 10
    },
    Cabasa = {
        Yaw = -95,
        Pitch = 14
    },
    Maracas = {
        Yaw = 0,
        Pitch = 8
    },
    Cowbell = {
        Yaw = 50,
        Pitch = 22
    },
    Claves = {
        Yaw = 0,
        Pitch = 35
    },
    Triangle = {
        Yaw = 0,
        Pitch = 6
    },
    Woodblock = {
        Yaw = 22,
        Pitch = 24
    }
};
u461.TenorSax = u461.AltoSax;
u461.BariSax = {
    Yaw = 62,
    Pitch = 6,
    Stand = { "Body" },
    Front = { "Bell", "BellRim" }
};
u461.BassTrombone = u461.Trombone;
u461.Brushes = u461.Drums;
local u462 = {
    Yaw = 25,
    Pitch = 12
};

local function poseForView(u463, p464) -- Line: 1983
    local u465 = {};

    for _, v in u463:IsA("BasePart") and { u463 } or u463:GetDescendants() do
        if v:IsA("BasePart") and v.Transparency < 0.98 then
            table.insert(u465, v);
        end;
    end;

    local function line(p466, p467) -- Line: 1991
        -- upvalues: u465 (copy)
        local v468 = 0;
        local v469 = 0.05;
        local v470 = nil;
        local v471 = nil;
        local v472 = nil;

        for i, v in u465 do
            if table.find(p466, v.Name) then
                v468 = v468 + 1;
                v471 = v;
                local v473 = v471;
                local v474 = v471;
                v471 = v473;
                v474 = v473;

                for i2 = i + 1, #u465 do
                    local v475 = u465[i2];
                    local v476 = not table.find(p466, v475.Name) and 0 or (v475.Position - v473.Position).Magnitude;
                    local v477;

                    if v469 < v476 then
                        v470 = v473.Position;
                        v472 = v475.Position;
                        v469 = v476;
                        v477 = i2;
                    else
                        v477 = i2;
                    end;
                end;
            end;
        end;

        if not v470 and v468 == 1 then
            local Size = v471.Size;
            local CFrame2 = v471.CFrame;
            local v478;

            if Size.X >= Size.Y and Size.X >= Size.Z then
                v478 = CFrame2.RightVector * Size.X;
            elseif Size.Y >= Size.Z then
                v478 = CFrame2.UpVector * Size.Y;
            else
                v478 = CFrame2.LookVector * Size.Z;
            end;

            v470 = CFrame2.Position + v478 / 2;
            v472 = CFrame2.Position - v478 / 2;
        end;

        if v470 and v472 then
            if (v470 - v472):Dot(p467) >= 0 then
                local v479 = v470;
                v470 = v472;
                v472 = v479;
            end;
        else
            local v480 = v470;
            v470 = v472;
            v472 = v480;
        end;

        return v472, v470;
    end;

    local function turn(p481, p482) -- Line: 2017
        -- upvalues: u463 (copy)
        local v483 = p481:Cross(p482);

        if v483.Magnitude > 0.001 and u463:IsA("Model") then
            local Position = u463:GetBoundingBox().Position;
            local CFrame_new_ret = CFrame.new(Position);
            local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
            local Unit = v483.Unit;
            local v484 = p481:Dot(p482);
            local math_clamp_ret = math.clamp(v484, -1, 1);
            u463:PivotTo(CFrame_new_ret * CFrame_fromAxisAngle(Unit, (math.acos(math_clamp_ret))) * CFrame.new(-Position) * u463:GetPivot());
        end;
    end;

    if p464.Stand then
        local v485, v486 = line(p464.Stand, Vector3.new(0, 1, 0));

        if v485 then
            turn((v485 - v486).Unit, Vector3.new(0, 1, 0));
        end;
    elseif p464.Level then
        local v487, v488 = line(p464.Level, Vector3.new(0, 0, 1));

        if v487 then
            local Unit = (v487 - v488).Unit;
            local v489 = Unit * Vector3.new(1, 0, 1);

            if v489.Magnitude > 0.1 then
                turn(Unit, v489.Unit);
            end;
        end;
    end;

    local Yaw = p464.Yaw;

    if p464.Front and p464.Stand then
        local v490, v491 = line(p464.Stand, Vector3.new(0, 1, 0));
        local v492 = Vector3.new(0, 0, 0);
        local v493 = 0;

        for _, v in u465 do
            if table.find(p464.Front, v.Name) then
                v492 = v492 + v.Position;
                v493 = v493 + 1;
            end;
        end;

        if v490 and v493 > 0 then
            local v494 = v492 / v493 - (v490 + v491) / 2;

            if math.abs(v494.X) + math.abs(v494.Z) > 0.05 then
                local math_atan2_ret = math.atan2(v494.X, -v494.Z);
                Yaw = Yaw + math.deg(math_atan2_ret);
            end;
        end;
    end;

    local v495 = {};

    for _, v in u465 do
        local v496 = v.Size / 2;
        local CFrame2 = v.CFrame;
        local v497;

        if v:IsA("Part") then
            v497 = v.Shape;
        else
            v497 = nil;
        end;

        if v497 == Enum.PartType.Cylinder then
            local math_min_ret = math.min(v496.Y, v496.Z);

            for i = 0, 7 do
                local v498 = i * 3.141592653589793 / 4;
                local X = v496.X;
                local v499 = math_min_ret * math.cos(v498);
                local v500 = math_min_ret * math.sin(v498);
                local v501 = CFrame2 * Vector3.new(X, v499, v500);
                table.insert(v495, v501);
                local v502 = -v496.X;
                local v503 = math_min_ret * math.cos(v498);
                local v504 = math_min_ret * math.sin(v498);
                local v505 = CFrame2 * Vector3.new(v502, v503, v504);
                table.insert(v495, v505);
                local _ = i;
            end;
        elseif v497 == Enum.PartType.Ball then
            local v506 = math.min(v496.X, v496.Y, v496.Z) * 1.1;
            local v507 = v;

            for _, v2 in { Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1) } do
                table.insert(v495, v507.Position + v2 * v506);
                table.insert(v495, v507.Position - v2 * v506);
            end;
        else
            for i = 0, 7 do
                local v508;

                if i % 2 == 0 then
                    v508 = v496.X;
                else
                    v508 = -v496.X;
                end;

                local v509;

                if i % 4 < 2 then
                    v509 = v496.Y;
                else
                    v509 = -v496.Y;
                end;

                local v510;

                if i < 4 then
                    v510 = v496.Z;
                else
                    v510 = -v496.Z;
                end;

                local v511 = CFrame2 * Vector3.new(v508, v509, v510);
                table.insert(v495, v511);
                local _ = i;
            end;
        end;
    end;

    if #v495 == 0 then
        return Vector3.new(0, 0, 0), { Vector3.new(1, 1, 1), Vector3.new(-1, -1, -1) }, Yaw;
    end;

    local v512 = v495[1];
    local v513 = v495[1];

    for _, v in v495 do
        v512 = v512:Min(v);
        v513 = v513:Max(v);
    end;

    local v514 = (v512 + v513) / 2;

    for i, v in v495 do
        v495[i] = v - v514;
    end;

    return v514, v495, Yaw;
end;

local function buildViewport(p515, p516, p517) -- Line: 2100
    -- upvalues: new (copy), u461 (copy), u462 (copy), poseForView (copy)
    local u518 = new("ViewportFrame", {
        Name = "Live",
        BackgroundTransparency = 1,
        LightDirection = Vector3.new(-1, -1.2, -0.8),
        Size = UDim2.fromScale(1, 1),
        ZIndex = p517 or 1,
        Ambient = Color3.fromRGB(132, 120, 108),
        LightColor = Color3.fromRGB(255, 228, 186),
        Parent = p516
    });
    local v519 = p515:Clone();
    local v520 = u461[p515.Name] or u462;
    local u521, u522, v523 = poseForView(v519, v520);
    v519.Parent = u518;
    local Camera = Instance.new("Camera");
    Camera.Parent = u518;
    u518.CurrentCamera = Camera;
    local math_rad_ret = math.rad(v520.Pitch);
    local math_sin_ret = math.sin(math_rad_ret);
    local math_rad_ret2 = math.rad(v520.Pitch);
    local math_cos_ret = math.cos(math_rad_ret2);
    local math_rad_ret3 = math.rad(v523);
    local v524 = math_cos_ret * math.sin(math_rad_ret3);
    local math_rad_ret4 = math.rad(v523);
    local v525 = -math_cos_ret * math.cos(math_rad_ret4);
    local Vector3_new_ret = Vector3.new(v524, math_sin_ret, v525);
    local Unit = (Vector3.new(0, 1, 0)):Cross(Vector3_new_ret).Unit;
    local u526 = Vector3_new_ret:Cross(Unit);
    local u527 = {
        Aspect = 1,
        Angle = nil,
        Fits = {}
    };

    local function u543(p528) -- Line: 2117
        -- upvalues: u527 (copy), Camera (copy), u522 (copy), math_cos_ret (copy), math_sin_ret (copy), Unit (copy), u526 (copy), Vector3_new_ret (copy)
        local v529 = u527.Fits[p528];

        if v529 then
            return v529;
        end;

        local v530 = 0.2867453857588079 / math.max(1, u527.Aspect);
        local math_atan_ret = math.atan(v530);
        Camera.FieldOfView = math.deg(math_atan_ret) * 2;
        local v531 = v530 * 0.93;
        local v532 = v531 * u527.Aspect;
        local v533 = (-1 / 0);
        local v534 = (-1 / 0);
        local v535 = (-1 / 0);
        local v536 = (-1 / 0);

        for _, v in u522 do
            if p528 then
                local math_sqrt_ret = math.sqrt(v.X * v.X + v.Z * v.Z);
                local Y = v.Y;
                local v537 = math_sqrt_ret * math.sqrt(1 + math_cos_ret * math_cos_ret * v532 * v532) + Y * math_sin_ret * v532;
                v534 = math.max(v534, v537);
                local v538 = Y * (math_cos_ret + math_sin_ret * v531) + math_sqrt_ret * math.abs(math_cos_ret * v531 - math_sin_ret);
                v535 = math.max(v535, v538);
                v533 = math.max(v533, Y * (math_sin_ret * v531 - math_cos_ret) + math_sqrt_ret * (math_sin_ret + math_cos_ret * v531));
            else
                local v539 = v:Dot(Unit);
                local v540 = v:Dot(u526);
                local v541 = v:Dot(Vector3_new_ret);
                v534 = math.max(v534, v539 + v541 * v532);
                v536 = math.max(v536, -v539 + v541 * v532);
                v535 = math.max(v535, v540 + v541 * v531);
                v533 = math.max(v533, -v540 + v541 * v531);
            end;
        end;

        if p528 then
            v536 = v534;
        end;

        local v542 = Unit * ((v534 - v536) / 2) + u526 * ((v535 - v533) / 2) + Vector3_new_ret * math.max((v534 + v536) / (2 * v532), (v535 + v533) / (v531 * 2), 0.2);
        u527.Fits[p528] = v542;

        return v542;
    end;

    local function aim(p544) -- Line: 2149
        -- upvalues: u527 (copy), u521 (copy), u543 (copy), Camera (copy), Vector3_new_ret (copy), u518 (copy)
        u527.Angle = p544;
        local CFrame_Angles_ret = CFrame.Angles(0, p544 or 0, 0);
        local v545 = u521 + CFrame_Angles_ret:VectorToWorldSpace((u543(p544 ~= nil)));
        Camera.CFrame = CFrame.lookAt(v545, v545 - CFrame_Angles_ret:VectorToWorldSpace(Vector3_new_ret));
        u518.LightDirection = Camera.CFrame:VectorToWorldSpace(Vector3.new(-0.45, -0.9, -1.4));
    end;

    local function resized() -- Line: 2156
        -- upvalues: u518 (copy), u527 (copy), aim (copy)
        local AbsoluteSize = u518.AbsoluteSize;
        local v546;

        if AbsoluteSize.X > 1 and AbsoluteSize.Y > 1 then
            v546 = AbsoluteSize.X / AbsoluteSize.Y;
        else
            v546 = u527.Aspect;
        end;

        if math.abs(v546 - u527.Aspect) > 0.01 * u527.Aspect then
            u527.Aspect = v546;
            table.clear(u527.Fits);
            aim(u527.Angle);
        end;
    end;

    aim(nil);
    resized();
    u518:GetPropertyChangedSignal("AbsoluteSize"):Connect(resized);

    return u518, v519, u521, Camera, aim;
end;

function u1.instrumentView(p547, p548, p549) -- Line: 2173
    -- upvalues: new (copy), findModel (copy), buildViewport (copy), u1 (copy)
    local v550 = new("Frame", {
        Name = "Preview",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = p549 or 1,
        Parent = p548
    });
    local v551 = findModel(p547);

    if not v551 then
        u1.instrumentBadge(p547, v550, p549);

        return v550;
    end;

    local v552, v553, v554 = buildViewport(v551, v550, p549);
    v550:SetAttribute("Has3D", true);

    return v550, v552, v553, v554;
end;

local u555 = nil;

function u1.LowGraphics() -- Line: 2193
    -- upvalues: u555 (ref), Shared (copy), u1 (copy)
    if u555 == nil then
        local success, result = pcall(function() -- Line: 2195
            -- upvalues: Shared (ref)
            local Core = script.Parent.Parent:FindFirstChild("Core");

            if Core then
                Core = Core:FindFirstChild("Detail");
            end;

            if Core and require(Shared.Config).LowDetailShop ~= false then
                return require(Core).Low;
            end;

            return false;
        end);

        if not success or type(result) ~= "function" then
            result = false;
        end;

        u555 = result;
    end;

    if u555 and u555() then
        return true;
    end;

    local Ctx = u1.Ctx;
    local v556 = Ctx and Ctx.Settings and Ctx.Settings.Get();

    if v556 and (v556.ReducedEffects == true or (v556.AudienceEffects == "Reduced" or v556.AudienceEffects == "Off")) then
        return true;
    end;

    local success, result = pcall(function() -- Line: 2210
        return UserSettings():GetService("UserGameSettings").SavedQualityLevel;
    end);

    if not success or typeof(result) ~= "EnumItem" then
        return false;
    end;

    local v557 = tonumber(string.match(result.Name, "^QualityLevel(%d+)$"));
    local v558;

    if v557 == nil then
        v558 = false;
    else
        v558 = v557 <= 3;
    end;

    return v558;
end;

local success, result = pcall(require, Shared.Timing);

function u1.musicalBeat(p559, p560) -- Line: 2224
    -- upvalues: success (copy), result (copy)
    if success and (result.MusicalBeat and (p559 and type(p560) == "number")) then
        return result.MusicalBeat(p559, p560);
    end;

    return p560;
end;

function u1.clockBeat(p561, p562) -- Line: 2230
    -- upvalues: success (copy), result (copy)
    if success and (result.ClockBeat and (p561 and type(p562) == "number")) then
        return result.ClockBeat(p561, p562);
    end;

    return p562;
end;

function u1.secPerBeatAt(p563, p564) -- Line: 2236
    -- upvalues: success (copy), result (copy)
    if success and (result.SecPerBeatAt and (p563 and type(p564) == "number")) then
        return result.SecPerBeatAt(p563, p564);
    end;

    if p563 then
        p563 = p563.SecPerBeat;
    end;

    return p563;
end;

function u1.parseBestKey(p565) -- Line: 2246
    -- upvalues: Shared (copy)
    if type(p565) ~= "string" then
        return nil;
    end;

    local success2, result2 = pcall(require, Shared.Progression);

    if success2 and result2.ParseBestKey then
        return result2.ParseBestKey(p565);
    end;

    local string_match_ret, v566, v567 = string.match(p565, "^([^:]+):([^:]+):([^:]+)$");

    if string_match_ret then
        return string_match_ret, v566, v567;
    end;

    local string_match_ret2, v568 = string.match(p565, "^([^:]+):([^:]+)$");

    return string_match_ret2, v568, nil;
end;

local u569 = {};

function u1.paintFinish(u570, p571) -- Line: 2266
    -- upvalues: u569 (copy), Skins (copy), Shared (copy)
    if not u570 then
        return;
    end;

    if u569[u570] == nil then
        u570.Destroying:Once(function() -- Line: 2271
            -- upvalues: u569 (ref), u570 (copy)
            u569[u570] = nil;
        end);
    end;

    Skins.Clear(u569[u570] or nil);
    u569[u570] = false;

    if type(p571) == "string" then
        local success2, result2 = pcall(require, Shared.Progression);

        if success2 and result2.CosmeticById then
            p571 = result2.CosmeticById[p571];
        else
            p571 = nil;
        end;
    end;

    if type(p571) ~= "table" or (p571.Kind ~= "Finish" or not (p571.Colors and p571.Colors[1])) then
        return;
    end;

    local success2, result2 = pcall(require, Shared.Progression);

    if success2 and (result2.DefaultLook and p571.Id == result2.DefaultLook.Finish) then
        return;
    end;

    u569[u570] = Skins.PaintFinish(u570, p571, {
        Preview = true
    }) or false;
end;

local u572 = {};
u572.__index = u572;
local u573 = {};

local function forgetHidden(p574) -- Line: 2304
    -- upvalues: u573 (copy)
    local table_find_ret = table.find(u573, p574);

    if table_find_ret then
        table.remove(u573, table_find_ret);
    end;
end;

function u1.stageLight(p575, p576, p577) -- Line: 2315
    -- upvalues: new (copy), u1 (copy), UITheme (copy)
    local v578 = p577 or {};

    return new("Frame", {
        Name = "LightWash",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        ZIndex = p576,
        Paint = {
            BackgroundColor3 = "AccentBright"
        },
        Parent = p575
    }, { u1.corner(v578.Radius or UITheme.Radius.Medium), new("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.78), NumberSequenceKeypoint.new(0.5, 0.94), NumberSequenceKeypoint.new(1, 1) })
        }) }), new("Frame", {
        Name = "FloorShadow",
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, v578.FloorY or 0.86),
        Size = UDim2.fromScale(v578.ShadowW or 0.56, 0.07),
        BackgroundColor3 = Color3.new(0, 0, 0),
        ZIndex = p576,
        Parent = p575
    }, { new("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }), new("UIGradient", {
            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.5), NumberSequenceKeypoint.new(1, 1) })
        }) });
end;

function u1.instrumentPreview(p579, p580, p581) -- Line: 2336
    -- upvalues: u572 (copy), new (copy)
    local v582 = setmetatable({
        Live = false,
        Z = p581 or 1
    }, u572);
    v582.Holder = new("Frame", {
        Name = "Preview",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = v582.Z,
        Parent = p580
    });
    v582:SetInstrument(p579);

    return v582;
end;

function u572.SetInstrument(p583, p584) -- Line: 2343
    -- upvalues: findModel (copy), new (copy), u1 (copy)
    if p583.Static and p583.Inst == p584 then
        return;
    end;

    local Live = p583.Live;
    local AllowLow = p583.AllowLow;
    p583:Release();

    if p583.Static then
        p583.Static:Destroy();
    end;

    p583.Inst = p584;
    p583.Model = findModel(p584);
    local v585 = p583.Model and p583.Model:GetAttribute("Thumbnail");

    if type(v585) == "string" and v585 ~= "" then
        p583.Static = new("ImageLabel", {
            Name = "Static",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Fit,
            Image = v585,
            ZIndex = p583.Z,
            Parent = p583.Holder
        });
    else
        p583.Static = u1.instrumentBadge(p584, p583.Holder, p583.Z);
    end;

    p583.Holder:SetAttribute("Has3D", p583.Model ~= nil);

    if p583.Finish then
        p583:SetFinish(p583.Finish);
    end;

    if Live then
        p583:SetLive(true, AllowLow);
    end;
end;

function u572.SetLive(p586, p587, p588) -- Line: 2369
    -- upvalues: u1 (copy), u573 (copy), buildViewport (copy)
    p586.AllowLow = p588 == true;
    local v589;

    if p587 == true and (p586.Model ~= nil and p586.Holder.Parent ~= nil) then
        v589 = p586.AllowLow or not u1.LowGraphics();
    else
        v589 = false;
    end;

    if not v589 then
        if p586.Live then
            p586.Live = false;
            p586:SetSpin(false);
            p586.Static.Visible = true;

            if p586.VF then
                p586.VF.Visible = false;
                table.insert(u573, p586);

                while #u573 > 3 do
                    table.remove(u573, 1):Release();
                end;
            end;
        end;

        return;
    end;

    if p586.Live then
        return;
    end;

    local table_find_ret = table.find(u573, p586);

    if table_find_ret then
        table.remove(u573, table_find_ret);
    end;

    if not p586.VF then
        local v590, v591, v592, _, v593, v594 = pcall(buildViewport, p586.Model, p586.Holder, p586.Z);

        if not v590 then
            return;
        end;

        p586.VF = v591;
        p586.Clone = v592;
        p586.Cam = v593;
        p586.Aim = v594;
        p586.Angle = 0;

        if p586.Finish then
            u1.paintFinish(v592, p586.Finish);
        end;
    end;

    p586.Live = true;
    p586.VF.Visible = true;
    p586.Static.Visible = false;
end;

function u572.SetSpin(u595, p596) -- Line: 2408
    -- upvalues: u1 (copy), RunService (copy)
    local v597;

    if p596 == true then
        v597 = u595.Live;

        if v597 then
            if u595.Cam == nil then
                v597 = false;
            else
                v597 = not u1.Reduced();
            end;
        end;
    else
        v597 = false;
    end;

    if v597 == (u595.SpinConn ~= nil) then
        return;
    end;

    if v597 then
        u595.SpinConn = RunService.RenderStepped:Connect(function(p598) -- Line: 2418
            -- upvalues: u595 (copy)
            if not (u595.Cam and u595.Holder.Parent) then
                u595:SetSpin(false);

                return;
            end;

            u595.Angle = (u595.Angle + p598 * 0.3490658503988659) % 6.283185307179586;
            u595.Aim(u595.Angle);
        end);

        return;
    end;

    u595.SpinConn:Disconnect();
    u595.SpinConn = nil;
end;

function u572.SetFinish(p599, p600) -- Line: 2430
    -- upvalues: u1 (copy), Shared (copy)
    p599.Finish = p600;

    if p599.Clone then
        u1.paintFinish(p599.Clone, p600);
    end;

    if type(p600) == "string" then
        local success2, result2 = pcall(require, Shared.Progression);

        if success2 and result2.CosmeticById then
            p600 = result2.CosmeticById[p600];
        else
            p600 = nil;
        end;
    end;

    local v601 = p599.Static and p599.Static:FindFirstChild("Disc");

    if v601 then
        v601 = v601:FindFirstChildOfClass("UIStroke");
    end;

    if v601 then
        if type(p600) == "table" and (p600.Colors and p600.Colors[1]) then
            u1.paint(v601, "Color", Color3.fromHex(p600.Colors[1]));

            return;
        end;

        local paint = u1.paint;
        local Inst = p599.Inst;
        local Get = require(Shared.Instruments).Get;
        local success2, result2 = pcall(Get, Inst);

        if not success2 then
            result2 = nil;
        end;

        if result2 then
            result2 = result2.Color;
        end;

        paint(v601, "Color", (not result2 or result2.R * 0.299 + result2.G * 0.587 + result2.B * 0.114 < 0.3) and "Accent" or result2);
    end;
end;

function u572.Release(p602) -- Line: 2451
    -- upvalues: u573 (copy)
    p602:SetSpin(false);
    local table_find_ret = table.find(u573, p602);

    if table_find_ret then
        table.remove(u573, table_find_ret);
    end;

    if p602.VF then
        p602.VF:Destroy();
        p602.VF = nil;
        p602.Clone = nil;
        p602.Cam = nil;
        p602.Aim = nil;
    end;

    p602.Live = false;

    if p602.Static then
        p602.Static.Visible = true;
    end;
end;

function u572.Destroy(p603) -- Line: 2464
    p603:Release();
    p603.Holder:Destroy();
end;

function u1.lockIcon(p604, p605, p606, p607) -- Line: 2471
    -- upvalues: new (copy), u1 (copy), UITheme (copy)
    local v608 = p605 or 20;
    local v609 = p606 or 1;
    local v610 = new("Frame", {
        Name = "Lock",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(v608, v608),
        ZIndex = v609,
        Parent = p604
    });
    local v611 = {
        Name = "Shackle",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.fromScale(0.56, 0.6),
        ZIndex = v609,
        Parent = v610
    };
    local v612 = {};
    local v613 = u1.corner(UITheme.Radius.Pill);
    local stroke = u1.stroke;
    local math_floor_ret = math.floor(v608 / 8 + 0.5);
    v612[1], v612[2] = v613, stroke(p607 or "Accent", math.max(2, math_floor_ret), 0);
    new("Frame", v611, v612);
    local v614 = {
        Name = "Body",
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Size = UDim2.fromScale(0.86, 0.56),
        ZIndex = v609 + 1,
        Paint = {
            BackgroundColor3 = p607 or "Accent"
        },
        Parent = v610
    };
    local v615 = {};
    local corner = u1.corner;
    local UDim_new = UDim.new;
    local math_floor_ret2 = math.floor(v608 / 7);
    v615[1] = corner(UDim_new(0, (math.max(2, math_floor_ret2))));
    new("Frame", v614, v615);
    local v616 = {
        Name = "Hole",
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.72)
    };
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_floor_ret3 = math.floor(v608 / 6);
    local math_max_ret = math.max(2, math_floor_ret3);
    local math_floor_ret4 = math.floor(v608 / 4);
    v616.Size = UDim2_fromOffset(math_max_ret, (math.max(3, math_floor_ret4)));
    v616.ZIndex = v609 + 2;
    v616.Paint = {
        BackgroundColor3 = "Panel"
    };
    v616.Parent = v610;
    new("Frame", v616, { u1.corner(UITheme.Radius.Pill) });

    return v610;
end;

function u1.openLock(u617) -- Line: 2488
    -- upvalues: u1 (copy), UITheme (copy)
    local Shackle = u617:FindFirstChild("Shackle");

    if not Shackle or u1.Reduced() then
        u617.Visible = false;

        return;
    end;

    u1.tween(Shackle, UITheme.Motion.Open, {
        Rotation = 24,
        Position = UDim2.new(0.62, 0, -0.28, 0)
    }, UITheme.Motion.EaseBack);
    task.delay(0.6, function() -- Line: 2495
        -- upvalues: u617 (copy), Shackle (copy)
        u617.Visible = false;
        Shackle.Position = UDim2.fromScale(0.5, 0);
        Shackle.Rotation = 0;
    end);
end;

function u1.chainLock(p618, u619, u620, p621) -- Line: 2507
    -- upvalues: new (copy), u1 (copy), UITheme (copy)
    local u622 = new("Frame", {
        Name = "ChainLock",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = u619,
        Parent = p618
    });
    local u623 = new("Frame", {
        Name = "Chains",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = u619,
        Parent = u622
    });
    local v624 = u1.lockIcon(u622, p621, u619 + 4, "AccentBright");
    v624.AnchorPoint = Vector2.new(0.5, 0.5);
    v624.Position = UDim2.new(0.5, 0, 0, u620);
    local u625 = nil;

    local function draw() -- Line: 2515
        -- upvalues: u622 (copy), u625 (ref), u623 (copy), u620 (copy), new (ref), u619 (copy), u1 (ref), UITheme (ref)
        local v626 = u622;
        local v627 = 1;

        while v626 and v626:IsA("GuiBase2d") do
            local v628 = v626:FindFirstChildOfClass("UIScale");

            if v628 then
                v627 = v627 * v628.Scale;
            end;

            v626 = v626.Parent;
        end;

        local math_max_ret = math.max(v627, 0.01);
        local math_floor_ret = math.floor(u622.AbsoluteSize.X / math_max_ret + 0.5);
        local math_floor_ret2 = math.floor(u622.AbsoluteSize.Y / math_max_ret + 0.5);
        local v629 = math_floor_ret .. "x" .. math_floor_ret2;

        if math_floor_ret < 20 or (math_floor_ret2 < 20 or v629 == u625) then
            return;
        end;

        u625 = v629;
        u623:ClearAllChildren();
        local Vector2_new_ret = Vector2.new(math_floor_ret / 2, u620);

        for _, v in {
            Vector2.new(5, 5),
            Vector2.new(math_floor_ret - 5, 5),
            Vector2.new(5, math_floor_ret2 - 5),
            Vector2.new(math_floor_ret - 5, math_floor_ret2 - 5)
        } do
            local v630 = v - Vector2_new_ret;
            local math_atan2_ret = math.atan2(v630.Y, v630.X);
            local math_deg_ret = math.deg(math_atan2_ret);
            local math_floor_ret3 = math.floor(v630.Magnitude / 6.5);
            local math_max_ret2 = math.max(2, math_floor_ret3);
            local v631 = v;

            for i = 1, math_max_ret2 do
                local v632 = Vector2_new_ret + v630 * (i / math_max_ret2);
                local v633 = i % 2 == 0;
                local v634 = {
                    Name = "Link",
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromOffset(v632.X, v632.Y),
                    Rotation = math_deg_ret,
                    ZIndex = u619
                };
                local v635;

                if v633 then
                    v635 = UDim2.fromOffset(7, 4);
                else
                    v635 = UDim2.fromOffset(8, 2);
                end;

                v634.Size = v635;
                v634.BackgroundTransparency = v633 and 1 or 0;
                v634.Paint = {
                    BackgroundColor3 = "Accent"
                };
                v634.Parent = u623;
                local v636 = {};
                local v637 = u1.corner(UITheme.Radius.Pill);
                local v638;

                if v633 then
                    v638 = u1.stroke("Accent", 1.5, 0);
                else
                    v638 = nil;
                end;

                v636[1], v636[2] = v637, v638;
                new("Frame", v634, v636);
                local _ = i;
            end;

            new("Frame", {
                Name = "Bolt",
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(v631.X, v631.Y),
                Size = UDim2.fromOffset(6, 6),
                ZIndex = u619 + 1,
                Paint = {
                    BackgroundColor3 = "AccentBright"
                },
                Parent = u623
            }, { u1.corner(UITheme.Radius.Pill) });
        end;
    end;

    u622:GetPropertyChangedSignal("AbsoluteSize"):Connect(draw);
    draw();

    return u622, v624;
end;

local u639 = "Panel";

local function holeOf(p640) -- Line: 2567
    -- upvalues: u639 (ref)
    if p640 == "Panel" then
        return u639;
    end;

    return p640;
end;

local function iconPart(p641, p642, p643, p644, p645, p646, p647, p648) -- Line: 2571
    -- upvalues: u639 (ref), new (copy), u1 (copy), UITheme (copy)
    local v649 = p648 or {};
    local v650 = v649.Token or p643;

    if v650 == "Panel" then
        v650 = u639;
    end;

    local v651 = new("Frame", {
        BorderSizePixel = 0,
        Name = v649.Name or "Part",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(p644, p645),
        Size = UDim2.fromScale(p646, p647),
        Rotation = v649.Rot or 0,
        ZIndex = p642 + (v649.Dz or 0),
        BackgroundTransparency = v649.Ring and 1 or (v649.Alpha or 0),
        Paint = {
            BackgroundColor3 = v650
        },
        Parent = p641
    });

    if v649.Round then
        local corner = u1.corner;
        local v652;

        if v649.Round == true then
            v652 = UITheme.Radius.Pill;
        else
            v652 = UDim.new(v649.Round, 0);
        end;

        corner(v652).Parent = v651;
    end;

    if v649.Ring then
        u1.stroke(v650, v649.Ring, 0).Parent = v651;
    end;

    return v651;
end;

local function iconText(p653, p654, p655, p656, p657) -- Line: 2587
    -- upvalues: new (copy), UITheme (copy), u639 (ref)
    local v658 = {
        Name = "Glyph",
        BackgroundTransparency = 1,
        TextScaled = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.52),
        Size = UDim2.fromScale(p657 or 1, p657 or 1),
        FontFace = UITheme.Font.BodyBold,
        Text = p656,
        ZIndex = p654
    };
    local v659 = {};

    if p655 == "Panel" then
        p655 = u639;
    end;

    v659.TextColor3 = p655;
    v658.Paint = v659;
    v658.Parent = p653;

    return new("TextLabel", v658);
end;

local u740 = {
    note = function(p660, p661, p662) -- Line: 2595, Name: note
        -- upvalues: iconPart (copy)
        iconPart(p660, p661, p662, 0.38, 0.76, 0.38, 0.27, {
            Round = true,
            Rot = -20
        });
        iconPart(p660, p661, p662, 0.53, 0.44, 0.09, 0.62);
        iconPart(p660, p661, p662, 0.66, 0.22, 0.3, 0.1, {
            Rot = 35,
            Round = true
        });
    end,

    notes = function(p663, p664, p665) -- Line: 2600, Name: notes
        -- upvalues: iconPart (copy)
        iconPart(p663, p664, p665, 0.26, 0.78, 0.32, 0.23, {
            Round = true,
            Rot = -20
        });
        iconPart(p663, p664, p665, 0.7, 0.7, 0.32, 0.23, {
            Round = true,
            Rot = -20
        });
        iconPart(p663, p664, p665, 0.39, 0.47, 0.08, 0.6);
        iconPart(p663, p664, p665, 0.83, 0.4, 0.08, 0.6);
        iconPart(p663, p664, p665, 0.61, 0.14, 0.52, 0.1, {
            Rot = -9
        });
    end,

    gear = function(p666, p667, p668) -- Line: 2607, Name: gear
        -- upvalues: iconPart (copy)
        for _, v in { 0, 45, 90, 135 } do
            iconPart(p666, p667, p668, 0.5, 0.5, 0.2, 0.94, {
                Round = 0.2,
                Rot = v
            });
        end;

        iconPart(p666, p667, p668, 0.5, 0.5, 0.7, 0.7, {
            Round = true,
            Dz = 1
        });
        iconPart(p666, p667, p668, 0.5, 0.5, 0.3, 0.3, {
            Round = true,
            Token = "Panel",
            Dz = 2
        });
    end,

    door = function(p669, p670, p671) -- Line: 2614, Name: door
        -- upvalues: iconPart (copy)
        iconPart(p669, p670, p671, 0.5, 0.52, 0.62, 0.9, {
            Round = 0.1
        });
        iconPart(p669, p670, p671, 0.5, 0.56, 0.4, 0.68, {
            Token = "Panel",
            Dz = 1
        });
        iconPart(p669, p670, p671, 0.62, 0.58, 0.11, 0.11, {
            Round = true,
            Dz = 2
        });
    end,

    ticket = function(p672, p673, p674) -- Line: 2619, Name: ticket
        -- upvalues: iconPart (copy)
        iconPart(p672, p673, p674, 0.5, 0.5, 0.94, 0.6, {
            Round = 0.12
        });
        iconPart(p672, p673, p674, 0.03, 0.5, 0.22, 0.22, {
            Round = true,
            Token = "Panel",
            Dz = 1
        });
        iconPart(p672, p673, p674, 0.97, 0.5, 0.22, 0.22, {
            Round = true,
            Token = "Panel",
            Dz = 1
        });
        iconPart(p672, p673, p674, 0.68, 0.5, 0.06, 0.4, {
            Token = "Panel",
            Dz = 1
        });
    end,

    bag = function(p675, p676, p677, p678) -- Line: 2625, Name: bag
        -- upvalues: iconPart (copy)
        iconPart(p675, p676, p677, 0.33, 0.25, 0.22, 0.36, {
            Round = true,
            Ring = p678
        });
        iconPart(p675, p676, p677, 0.67, 0.25, 0.22, 0.36, {
            Round = true,
            Ring = p678
        });
        iconPart(p675, p676, p677, 0.5, 0.65, 0.86, 0.62, {
            Round = 0.1,
            Dz = 1
        });
        iconPart(p675, p676, p677, 0.33, 0.45, 0.11, 0.11, {
            Round = true,
            Token = "Panel",
            Dz = 2
        });
        iconPart(p675, p676, p677, 0.67, 0.45, 0.11, 0.11, {
            Round = true,
            Token = "Panel",
            Dz = 2
        });
    end,

    trophy = function(p679, p680, p681, p682) -- Line: 2633, Name: trophy
        -- upvalues: iconPart (copy)
        iconPart(p679, p680, p681, 0.22, 0.3, 0.24, 0.28, {
            Round = true,
            Ring = p682
        });
        iconPart(p679, p680, p681, 0.78, 0.3, 0.24, 0.28, {
            Round = true,
            Ring = p682
        });
        iconPart(p679, p680, p681, 0.5, 0.3, 0.56, 0.48, {
            Round = 0.42,
            Dz = 1
        });
        iconPart(p679, p680, p681, 0.5, 0.63, 0.13, 0.22, {
            Dz = 1
        });
        iconPart(p679, p680, p681, 0.5, 0.85, 0.56, 0.14, {
            Round = 0.3,
            Dz = 1
        });
    end,

    key = function(p683, p684, p685, p686) -- Line: 2640, Name: key
        -- upvalues: iconPart (copy)
        iconPart(p683, p684, p685, 0.27, 0.5, 0.4, 0.4, {
            Round = true,
            Ring = p686 * 1.3
        });
        iconPart(p683, p684, p685, 0.68, 0.5, 0.54, 0.12);
        iconPart(p683, p684, p685, 0.86, 0.63, 0.09, 0.22);
        iconPart(p683, p684, p685, 0.73, 0.61, 0.09, 0.17);
    end,

    coin = function(p687, p688, p689, p690) -- Line: 2646, Name: coin
        -- upvalues: iconPart (copy), iconText (copy)
        iconPart(p687, p688, p689, 0.5, 0.5, 0.9, 0.9, {
            Round = true
        });
        iconPart(p687, p688, p689, 0.5, 0.5, 0.66, 0.66, {
            Round = true,
            Token = "Panel",
            Dz = 1,
            Ring = math.max(1, p690 * 0.7)
        });
        iconText(p687, p688 + 2, "Panel", "♪", 0.5).Position = UDim2.fromScale(0.5, 0.5);
    end,

    ballot = function(p691, p692, p693) -- Line: 2652, Name: ballot
        -- upvalues: iconPart (copy)
        iconPart(p691, p692, p693, 0.5, 0.3, 0.5, 0.48, {
            Token = "Text",
            Round = 0.1
        });
        iconPart(p691, p692, p693, 0.5, 0.71, 0.94, 0.48, {
            Round = 0.12,
            Dz = 1
        });
        iconPart(p691, p692, p693, 0.5, 0.54, 0.58, 0.07, {
            Token = "Panel",
            Dz = 2
        });
    end,

    crown = function(p694, p695, p696) -- Line: 2657, Name: crown
        -- upvalues: iconPart (copy)
        iconPart(p694, p695, p696, 0.17, 0.42, 0.24, 0.24, {
            Rot = 45
        });
        iconPart(p694, p695, p696, 0.5, 0.32, 0.27, 0.27, {
            Rot = 45
        });
        iconPart(p694, p695, p696, 0.83, 0.42, 0.24, 0.24, {
            Rot = 45
        });
        iconPart(p694, p695, p696, 0.5, 0.6, 0.82, 0.28, {
            Dz = 1
        });
        iconPart(p694, p695, p696, 0.5, 0.8, 0.82, 0.16, {
            Round = 0.25,
            Dz = 1
        });
        iconPart(p694, p695, p696, 0.5, 0.62, 0.12, 0.12, {
            Round = true,
            Token = "Panel",
            Dz = 2
        });
    end,

    diamond = function(p697, p698, p699) -- Line: 2665, Name: diamond
        -- upvalues: iconPart (copy)
        iconPart(p697, p698, p699, 0.5, 0.52, 0.62, 0.62, {
            Rot = 45,
            Round = 0.08
        });
        iconPart(p697, p698, p699, 0.42, 0.44, 0.2, 0.2, {
            Rot = 45,
            Token = "Text",
            Alpha = 0.55,
            Dz = 1
        });
    end,

    mic = function(p700, p701, p702) -- Line: 2669, Name: mic
        -- upvalues: iconPart (copy)
        iconPart(p700, p701, p702, 0.5, 0.3, 0.46, 0.52, {
            Round = true
        });
        iconPart(p700, p701, p702, 0.5, 0.3, 0.46, 0.07, {
            Token = "Panel",
            Dz = 1
        });
        iconPart(p700, p701, p702, 0.5, 0.74, 0.17, 0.44, {
            Round = 0.4
        });
    end,

    star = function(p703, p704, p705) -- Line: 2674, Name: star
        -- upvalues: iconText (copy)
        iconText(p703, p704, p705, "★", 1.1);
    end,

    heart = function(p706, p707, p708) -- Line: 2677, Name: heart
        -- upvalues: iconText (copy)
        iconText(p706, p707, p708, "♥", 1.05);
    end,

    spark = function(p709, p710, p711) -- Line: 2680, Name: spark
        -- upvalues: iconPart (copy)
        iconPart(p709, p710, p711, 0.5, 0.5, 0.24, 0.96, {
            Round = true
        });
        iconPart(p709, p710, p711, 0.5, 0.5, 0.96, 0.24, {
            Round = true
        });
        iconPart(p709, p710, p711, 0.5, 0.5, 0.36, 0.36, {
            Rot = 45,
            Dz = 1
        });
    end,

    spot = function(p712, p713, p714) -- Line: 2685, Name: spot
        -- upvalues: iconPart (copy)
        iconPart(p712, p713, p714, 0.62, 0.64, 0.42, 0.62, {
            Rot = -40,
            Alpha = 0.55
        });
        iconPart(p712, p713, p714, 0.3, 0.3, 0.42, 0.34, {
            Round = 0.3,
            Rot = -40,
            Dz = 1
        });
    end,

    drum = function(p715, p716, p717) -- Line: 2689, Name: drum
        -- upvalues: iconPart (copy)
        iconPart(p715, p716, p717, 0.5, 0.64, 0.86, 0.46, {
            Round = 0.18
        });
        iconPart(p715, p716, p717, 0.5, 0.43, 0.86, 0.22, {
            Round = true,
            Token = "Text",
            Dz = 1
        });
        iconPart(p715, p716, p717, 0.3, 0.2, 0.07, 0.46, {
            Rot = -30,
            Round = true,
            Dz = 2
        });
        iconPart(p715, p716, p717, 0.7, 0.2, 0.07, 0.46, {
            Rot = 30,
            Round = true,
            Dz = 2
        });
    end,

    film = function(p718, p719, p720) -- Line: 2695, Name: film
        -- upvalues: iconPart (copy), new (copy), u639 (ref)
        iconPart(p718, p719, p720, 0.5, 0.65, 0.88, 0.56, {
            Round = 0.1
        });
        local v721 = iconPart(p718, p719, p720, 0.5, 0.26, 0.88, 0.17, {
            Rot = -10
        });
        v721.ClipsDescendants = true;
        v721:SetAttribute("ClipIntended", true);

        for _, v in { 0.3, 0.62 } do
            new("Frame", {
                BorderSizePixel = 0,
                Rotation = 25,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(v, 0.5),
                Size = UDim2.fromScale(0.12, 1.4),
                ZIndex = p719 + 1,
                Paint = {
                    BackgroundColor3 = u639
                },
                Parent = v721
            });
        end;
    end,

    camera = function(p722, p723, p724, p725) -- Line: 2704, Name: camera
        -- upvalues: iconPart (copy)
        iconPart(p722, p723, p724, 0.36, 0.26, 0.32, 0.16, {
            Round = 0.2
        });
        iconPart(p722, p723, p724, 0.5, 0.6, 0.92, 0.62, {
            Round = 0.14
        });
        iconPart(p722, p723, p724, 0.5, 0.6, 0.38, 0.38, {
            Round = true,
            Token = "Panel",
            Dz = 1,
            Ring = p725
        });
        iconPart(p722, p723, p724, 0.5, 0.6, 0.14, 0.14, {
            Round = true,
            Token = "Panel",
            Dz = 1
        });
    end,

    target = function(p726, p727, p728, p729) -- Line: 2710, Name: target
        -- upvalues: iconPart (copy)
        iconPart(p726, p727, p728, 0.5, 0.5, 0.86, 0.86, {
            Round = true,
            Ring = p729
        });
        iconPart(p726, p727, p728, 0.5, 0.5, 0.5, 0.5, {
            Round = true,
            Ring = p729
        });
        iconPart(p726, p727, p728, 0.5, 0.5, 0.18, 0.18, {
            Round = true
        });
    end,

    person = function(p730, p731, p732) -- Line: 2715, Name: person
        -- upvalues: iconPart (copy)
        iconPart(p730, p731, p732, 0.5, 0.28, 0.42, 0.42, {
            Round = true
        });
        iconPart(p730, p731, p732, 0.5, 0.8, 0.84, 0.44, {
            Round = true
        });
        iconPart(p730, p731, p732, 0.5, 0.9, 0.84, 0.24);
    end,

    hanger = function(p733, p734, p735, p736) -- Line: 2722, Name: hanger
        -- upvalues: iconPart (copy)
        iconPart(p733, p734, p735, 0.5, 0.17, 0.2, 0.2, {
            Round = true,
            Ring = p736
        });
        iconPart(p733, p734, p735, 0.5, 0.35, 0.09, 0.2);
        iconPart(p733, p734, p735, 0.27, 0.6, 0.6, 0.11, {
            Rot = -38,
            Round = true
        });
        iconPart(p733, p734, p735, 0.73, 0.6, 0.6, 0.11, {
            Rot = 38,
            Round = true
        });
        iconPart(p733, p734, p735, 0.5, 0.79, 0.96, 0.11, {
            Round = true
        });
    end,

    chart = function(p737, p738, p739) -- Line: 2730, Name: chart
        -- upvalues: iconPart (copy)
        iconPart(p737, p738, p739, 0.22, 0.72, 0.18, 0.36, {
            Round = 0.15
        });
        iconPart(p737, p738, p739, 0.5, 0.6, 0.18, 0.6, {
            Round = 0.15
        });
        iconPart(p737, p738, p739, 0.78, 0.5, 0.18, 0.8, {
            Round = 0.15
        });
    end
};
u1.ICONS = { "lock" };

for i in u740 do
    table.insert(u1.ICONS, i);
end;

table.sort(u1.ICONS);

function u1.isIcon(p741) -- Line: 2742
    -- upvalues: u740 (copy)
    local v742;

    if type(p741) == "string" then
        v742 = u740[p741] ~= nil and true or p741 == "lock";
    else
        v742 = false;
    end;

    return v742;
end;

function u1.icon(p743, p744, p745, p746, p747) -- Line: 2746
    -- upvalues: u1 (copy), new (copy), u740 (copy), u639 (ref)
    local v748 = p745 or 20;
    local v749 = p746 or 1;
    local v750 = p747 or "Accent";

    if p743 == "lock" then
        local v751 = u1.lockIcon(p744, v748, v749, v750);
        v751:SetAttribute("Icon", "lock");

        return v751;
    end;

    local v752 = new("Frame", {
        Name = "Icon",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(v748, v748),
        ZIndex = v749,
        Parent = p744
    });
    v752:SetAttribute("Icon", p743);
    local v753 = u740[p743] or u740.note;
    u639 = v750 == "OnGold" and "Gold" or "Panel";
    local math_floor_ret = math.floor(v748 * 0.09 + 0.5);
    v753(v752, v749, v750, (math.max(1.5, math_floor_ret)));
    u639 = "Panel";

    return v752;
end;

local function iconToken(p754) -- Line: 2765
    return p754:GetAttribute("Style") == "Gold" and "OnGold" or "Accent";
end;

function u1.setButtonIcon(p755, p756, p757) -- Line: 2773
    -- upvalues: u1 (copy)
    local Label = p755:FindFirstChild("Label");

    if not Label then
        return;
    end;

    local ButtonIcon = Label:FindFirstChild("ButtonIcon");

    if ButtonIcon then
        ButtonIcon:Destroy();
    end;

    p755:SetAttribute("Glyph", p756);
    p755:SetAttribute("GlyphToken", p757);

    if not p756 then
        Label.AnchorPoint = Vector2.zero;
        Label.AutomaticSize = Enum.AutomaticSize.None;
        Label.Position = UDim2.fromOffset(8, 0);
        Label.Size = UDim2.new(1, -16, 1, 0);
        Label.TextWrapped = true;

        return;
    end;

    local math_floor_ret = math.floor(Label.TextSize * 1.15 + 0.5);
    local math_clamp_ret = math.clamp(math_floor_ret, 14, 28);
    local v758 = u1.icon(p756, Label, math_clamp_ret, Label.ZIndex, p757 or (p755:GetAttribute("Style") == "Gold" and "OnGold" or "Accent"));
    v758.Name = "ButtonIcon";
    v758.AnchorPoint = Vector2.new(1, 0.5);
    Label.AnchorPoint = Vector2.new(0.5, 0.5);
    Label.AutomaticSize = Enum.AutomaticSize.X;
    Label.Size = UDim2.fromScale(0, 1);
    Label.TextWrapped = false;

    local function place() -- Line: 2800
        -- upvalues: Label (copy)
        local ButtonIcon2 = Label:FindFirstChild("ButtonIcon");

        if not ButtonIcon2 then
            return;
        end;

        local v759 = Label.Text == "" and 0 or 6;
        Label.Position = UDim2.new(0.5, (ButtonIcon2.Size.X.Offset + v759) / 2, 0.5, 0);
        ButtonIcon2.Position = UDim2.new(0, -v759, 0.5, 0);
    end;

    place();

    if not Label:GetAttribute("IconHooked") then
        Label:SetAttribute("IconHooked", true);
        Label:GetPropertyChangedSignal("Text"):Connect(place);
    end;
end;

function u1.portrait(p760) -- Line: 2818
    -- upvalues: new (copy), u1 (copy), UITheme (copy)
    local v761 = p760.Z or 1;
    local v762 = new("Frame", {
        BorderSizePixel = 0,
        Name = p760.Name or "Portrait",
        Size = UDim2.fromOffset(p760.Size or 20, p760.Size or 20),
        Position = p760.Pos or UDim2.new(),
        AnchorPoint = p760.Anchor or Vector2.zero,
        ZIndex = v761,
        Paint = {
            BackgroundColor3 = "PanelHi"
        },
        Parent = p760.Parent
    }, { u1.corner(UITheme.Radius.Pill), u1.stroke("StrokeSoft", 1, 0.2) });
    new("ImageLabel", {
        Name = "Image",
        BackgroundTransparency = 1,
        Image = "",
        Size = UDim2.fromScale(1, 1),
        ZIndex = v761 + 1,
        Parent = v762
    }, { u1.corner(UITheme.Radius.Pill) });
    new("Frame", {
        Name = "Npc",
        BorderSizePixel = 0,
        Rotation = 45,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.36, 0.36),
        ZIndex = v761 + 1,
        Paint = {
            BackgroundColor3 = "Accent"
        },
        Parent = v762
    });

    if (p760.Size or 20) >= 40 then
        v762:SetAttribute("Thumb", 150);
    end;

    u1.setPortrait(v762, p760.UserId);

    return v762;
end;

function u1.setPortrait(p763, p764) -- Line: 2835
    local v765;

    if type(p764) == "number" then
        v765 = p764 > 0;
    else
        v765 = false;
    end;

    local v766 = p763:GetAttribute("Thumb") or 48;
    local v767 = not v765 and "" or string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=%d&h=%d", p764, v766, v766);

    if p763.Image.Image ~= v767 then
        p763.Image.Image = v767;
    end;

    p763.Npc.Visible = not v765;
end;

function u1.LocalUserId() -- Line: 2846
    -- upvalues: u1 (copy), Players (copy)
    local Ctx = u1.Ctx;

    if Ctx and Ctx.LocalUserId then
        return Ctx.LocalUserId;
    end;

    local LocalPlayer = Players.LocalPlayer;

    return LocalPlayer and LocalPlayer.UserId or 0;
end;

function u1.PlayerName(p768) -- Line: 2855
    -- upvalues: Players (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p768);

    return PlayerByUserId and PlayerByUserId.DisplayName or nil;
end;

function u1.OtherPlayers() -- Line: 2861
    -- upvalues: u1 (copy), Players (copy)
    local Ctx = u1.Ctx;

    if Ctx and Ctx.MockPlayers then
        return Ctx.MockPlayers;
    end;

    local v769 = u1.LocalUserId();
    local v770 = {};

    for _, v in Players:GetPlayers() do
        if v.UserId ~= v769 then
            table.insert(v770, {
                UserId = v.UserId,
                Name = v.DisplayName
            });
        end;
    end;

    return v770;
end;

return u1;