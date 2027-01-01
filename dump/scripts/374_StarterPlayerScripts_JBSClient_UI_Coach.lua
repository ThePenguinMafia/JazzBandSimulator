-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local u1 = {};
local u2 = nil;
local JBS = game:GetService("ReplicatedStorage"):FindFirstChild("JBS");

if JBS then
    JBS = JBS:FindFirstChild("Shared");
end;

if JBS then
    JBS = JBS:FindFirstChild("FtueSteps");
end;

if JBS then
    local v3;
    v3, u2 = pcall(require, JBS);

    if not v3 or type(u2) ~= "table" then
        u2 = nil;
    end;
end;

local u4 = u2 and (u2.Version or 2) or 2;
local u5 = u2 and (u2.HintPrefix or "Ftue2_") or "Ftue2_";
u1.FtueSteps = u2;

function u1.Start(u6, u7) -- Line: 44
    -- upvalues: Players (copy), u2 (ref), RunService (copy), u4 (copy), u5 (copy), UserInputService (copy), u1 (copy)
    local Kit = u6.Kit;
    local new = Kit.new;
    local State = u7.State;
    local _ = Players.LocalPlayer;
    local u8 = {};

    local function track(u9) -- Line: 52
        -- upvalues: u2 (ref), RunService (ref), u7 (copy), u4 (ref)
        if u2 and (u2.EventIds and (not u2.EventIds[u9] and RunService:IsStudio())) then
            warn("[JBS Coach] Ftue step " .. tostring(u9) .. " is not in Shared/FtueSteps.Events; add it there");
        end;

        task.spawn(function() -- Line: 56
            -- upvalues: u7 (ref), u9 (copy), u4 (ref)
            pcall(u7.Actions.Call, "Ftue", {
                step = u9,
                v = u4
            });
        end);
    end;

    local function prof() -- Line: 60
        -- upvalues: State (copy)
        return State.Profile;
    end;

    local function songsPlayed() -- Line: 63
        -- upvalues: State (copy)
        local Profile = State.Profile;

        return Profile and (Profile.Stats and tonumber(Profile.Stats.Songs)) or 0;
    end;

    local function saveId(p10) -- Line: 67
        -- upvalues: u2 (ref), u5 (ref)
        if u2 and u2.CoachId then
            local success, result = pcall(u2.CoachId, p10);

            if success and type(result) == "string" then
                return result;
            end;
        end;

        return u5 .. p10;
    end;

    local function device() -- Line: 96
        -- upvalues: u7 (copy), UserInputService (ref)
        local Input = u7.Input;
        local success, result = pcall(function() -- Line: 98
            -- upvalues: Input (copy)
            local v11 = Input and Input.DeviceKind and Input:DeviceKind();

            return v11;
        end);

        if success and (result == "Touch" or (result == "Gamepad" or result == "Keyboard")) then
            return result;
        end;

        local LastInputType = UserInputService:GetLastInputType();

        return LastInputType == Enum.UserInputType.Touch and "Touch" or (string.find(LastInputType.Name, "Gamepad", 1, true) and "Gamepad" or "Keyboard");
    end;

    local function padA() -- Line: 112
        -- upvalues: u7 (copy)
        local Input = u7.Input;
        local success, result = pcall(function() -- Line: 114
            -- upvalues: Input (copy)
            return Input:PadLabel("ButtonA");
        end);

        return not (success and (type(result) == "string" and result ~= "")) and "A" or result;
    end;

    local function laneKeys() -- Line: 130
        -- upvalues: u7 (copy), device (copy)
        local Input = u7.Input;
        local v12 = {};

        for i = 1, 4 do
            local success, result = pcall(function() -- Line: 134
                -- upvalues: Input (copy), i (copy)
                return Input:KeyLabel("Rhythm", i);
            end);
            local v13;

            if success and (type(result) == "string" and result ~= "") then
                table.insert(v12, result);
                v13 = i;
            else
                v13 = i;
            end;
        end;

        if #v12 < 4 then
            return device() ~= "Touch" and "D F J K" or nil;
        end;

        return table.concat(v12, " ");
    end;

    u6.Ftue = {
        Track = track,

        Saved = function(p14) -- Line: 76, Name: saved
            -- upvalues: u8 (copy), State (copy), u2 (ref), u5 (ref)
            if u8[p14] then
                return true;
            end;

            local Profile = State.Profile;

            if Profile then
                if type(Profile.Hints) == "table" then
                    local Hints = Profile.Hints;
                    local v15;

                    if u2 and u2.CoachId then
                        local v16;
                        v16, v15 = pcall(u2.CoachId, p14);

                        if not v16 or type(v15) ~= "string" then
                            v15 = u5 .. p14;
                        end;
                    else
                        v15 = u5 .. p14;
                    end;

                    Profile = Hints[v15];
                else
                    Profile = false;
                end;
            end;

            return Profile == true and true or Profile == 1;
        end,

        Save = function(u17) -- Line: 84, Name: save
            -- upvalues: u8 (copy), track (copy), u7 (copy), u2 (ref), u5 (ref)
            if u8[u17] then
                return;
            end;

            u8[u17] = true;
            track(u17);
            task.spawn(function() -- Line: 90
                -- upvalues: u7 (ref), u17 (copy), u2 (ref), u5 (ref)
                local Call = u7.Actions.Call;
                local v18 = {
                    state = "Done"
                };
                local v19 = u17;
                local v20;

                if u2 and u2.CoachId then
                    local v21;
                    v21, v20 = pcall(u2.CoachId, v19);

                    if not v21 or type(v20) ~= "string" then
                        v20 = u5 .. v19;
                    end;
                else
                    v20 = u5 .. v19;
                end;

                v18.id = v20;
                pcall(Call, "Hint", v18);
            end);
        end,

        Device = device,

        Verb = function() -- Line: 120, Name: verb
            -- upvalues: device (copy), u7 (copy)
            local v22 = device();

            if v22 == "Touch" then
                return "Tap";
            end;

            if v22 ~= "Gamepad" then
                return "Click";
            end;

            local Input = u7.Input;
            local success, result = pcall(function() -- Line: 114
                -- upvalues: Input (copy)
                return Input:PadLabel("ButtonA");
            end);

            return "Press " .. (not (success and (type(result) == "string" and result ~= "")) and "A" or result);
        end,

        LaneKeys = laneKeys,
        Version = u4
    };
    local u23 = Kit.panel({
        Name = "CoachMark",
        Color = "PanelHi",
        Z = 50,
        StrokeTransparency = 0,
        Anchor = Vector2.new(0.5, 1),
        Pos = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(0, 52),
        Auto = Enum.AutomaticSize.X,
        Radius = Kit.Theme.Radius.Pill,
        Parent = u6.Layers.Modal
    });
    u23.Visible = false;
    u23:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 154
        -- upvalues: u23 (copy), Kit (copy)
        if not u23.Visible then
            Kit.overLanes("Coach", false);
        end;

        Kit.room("Coach", u23.Visible, u23.AbsolutePosition.Y + u23.AbsoluteSize.Y);
    end);

    for _, v in { "AbsolutePosition", "AbsoluteSize" } do
        u23:GetPropertyChangedSignal(v):Connect(function() -- Line: 161
            -- upvalues: u23 (copy), Kit (copy)
            if u23.Visible then
                Kit.room("Coach", true, u23.AbsolutePosition.Y + u23.AbsoluteSize.Y);
            end;
        end);
    end;

    u23.Active = false;
    local v24 = u23:FindFirstChildOfClass("UIStroke");

    if v24 then
        Kit.paint(v24, "Color", "AccentBright");
        v24.Thickness = 2;
    end;

    Kit.pad(0, 22, 0, 16).Parent = u23;
    new("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = u23
    });
    local v25 = new("Frame", {
        Name = "GemSlot",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 51,
        Size = UDim2.fromOffset(28, 28),
        Parent = u23
    });
    local v26 = new("Frame", {
        Name = "Gem",
        BorderSizePixel = 0,
        Rotation = 45,
        ZIndex = 51,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(22, 22),
        Paint = {
            BackgroundColor3 = "Gold"
        },
        Parent = v25
    });
    local u27 = Kit.text({
        Name = "Arrow",
        Text = "",
        Font = "BodyBold",
        Size = 16,
        Color = "OnGold",
        Z = 52,
        Wrap = false,
        Dim = UDim2.fromScale(1, 1),
        X = Enum.TextXAlignment.Center,
        Parent = v26
    });
    u27.Rotation = -45;
    local u28 = Kit.text({
        Name = "Text",
        Text = "",
        Font = "BodyBold",
        Size = 20,
        Color = "Text",
        Z = 51,
        Wrap = false,
        Dim = UDim2.fromOffset(0, 30),
        Auto = Enum.AutomaticSize.X,
        Parent = u23
    });
    u28.LayoutOrder = 2;
    local u29 = new("UIScale", {
        Scale = 1,
        Parent = u23
    });
    local u30 = {
        step = nil,
        shownAt = 0,
        presses = 0
    };
    local u31 = nil;

    local function base(p32) -- Line: 188
        -- upvalues: Kit (copy), u6 (copy)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);

        return (p32 - u6.Root.AbsolutePosition) / math_max_ret;
    end;

    local u33 = 0;
    local u34 = 0;

    local function roomFor(p35, p36) -- Line: 198
        -- upvalues: u33 (ref), u34 (ref), u6 (copy)
        if p35 == u33 and p36 == u34 then
            return;
        end;

        u33 = p35;
        u34 = p36;
        local v37 = u6.Screens and u6.Screens.BandMenu;

        if v37 and v37.CoachRoom then
            v37.CoachRoom(p35, p36);
        end;
    end;

    local function place() -- Line: 212
        -- upvalues: u30 (copy), u31 (ref), u28 (copy), Kit (copy), u6 (copy), u23 (copy), u33 (ref), u34 (ref), u27 (copy)
        local v38 = u30.step and u31[u30.step];

        if not v38 then
            return;
        end;

        local v39, v40, v41, v42, v43;

        if v38.Target then
            v39, v40, v41, v42, v43 = v38.Target();
        else
            v40 = nil;
            v39 = nil;
            v41 = nil;
            v42 = nil;
            v43 = nil;
        end;

        if v40 ~= u30.kind then
            u30.kind = v40;
            u28.Text = v38.Text();
        end;

        local v44 = Kit.Base.Y < 520 and 44 or 52;
        local v45 = Kit.TopInset + 4;
        local v46 = Kit.Base.X / 2;
        local v47 = Kit.TopInset + 8;
        local v48;

        if v39 and (v39.Parent and v39.AbsoluteSize.Y > 0) then
            local AbsolutePosition = v39.AbsolutePosition;
            local math_max_ret = math.max(Kit.Scale or 1, 0.01);
            local v49 = (AbsolutePosition - u6.Root.AbsolutePosition) / math_max_ret;
            local v50 = v39.AbsolutePosition + v39.AbsoluteSize;
            local math_max_ret2 = math.max(Kit.Scale or 1, 0.01);
            local v51 = (v50 - u6.Root.AbsolutePosition) / math_max_ret2;
            v46 = (v49.X + v51.X) / 2;
            local Y = v49.Y;

            if v41 and (v41.Parent and v41.AbsoluteSize.Y > 0) then
                local AbsolutePosition2 = v41.AbsolutePosition;
                local math_max_ret3 = math.max(Kit.Scale or 1, 0.01);
                Y = math.min(Y, ((AbsolutePosition2 - u6.Root.AbsolutePosition) / math_max_ret3).Y);
            end;

            if v45 <= Y - 8 - v44 then
                v47 = Y - 8;
                v48 = 1;

                if v42 and (v42.Parent and v42.AbsoluteSize.Y > 0) then
                    local v52 = v42.AbsolutePosition + v42.AbsoluteSize;
                    local math_max_ret3 = math.max(Kit.Scale or 1, 0.01);
                    local v53 = ((v52 - u6.Root.AbsolutePosition) / math_max_ret3).Y + 4;

                    if v47 - v44 < v53 then
                        if v53 + v44 <= v49.Y then
                            v47 = v53 + v44;
                        else
                            v47 = math.clamp(v51.Y + 8, v45, Kit.Base.Y - v44 - 8);
                            v48 = 0;
                        end;
                    end;
                end;
            elseif v43 and (v43.Parent and v43.AbsoluteSize.Y > 0) then
                local AbsolutePosition2 = v43.AbsolutePosition;
                local math_max_ret3 = math.max(Kit.Scale or 1, 0.01);

                if math.floor(((AbsolutePosition2 - u6.Root.AbsolutePosition) / math_max_ret3).Y - 2 - v45) >= 36 then
                    local AbsolutePosition3 = v43.AbsolutePosition;
                    local math_max_ret4 = math.max(Kit.Scale or 1, 0.01);
                    v47 = math.floor(((AbsolutePosition3 - u6.Root.AbsolutePosition) / math_max_ret4).Y - 2);
                    local math_min_ret = math.min(v44, v47 - v45);
                    v44 = math.floor(math_min_ret);
                    v48 = 1;
                else
                    v47 = math.clamp(v51.Y + 8, v45, Kit.Base.Y - v44 - 8);
                    v48 = 0;
                end;
            else
                v47 = math.clamp(v51.Y + 8, v45, Kit.Base.Y - v44 - 8);
                v48 = 0;
            end;
        else
            v48 = 0;
        end;

        if not v39 and Kit.bandStacks() then
            local math_max_ret = math.max(Kit.Scale or 1, 0.01);

            for _, v in { "Throw", "Banners", "PracticeHud" } do
                local v54 = Kit.roomBottom(v);

                if v54 then
                    v47 = math.max(v47, (v54 - u6.Root.AbsolutePosition.Y) / math_max_ret + 6);
                end;
            end;
        end;

        local v55;

        if u30.step == "Lanes" then
            v55 = Kit.laneColumns();
        else
            v55 = false;
        end;

        if v55 then
            v46 = v55.Left.X + v55.Left.W / 2;
            v47 = v55.Left.Y;
            v48 = 0;
            v44 = 64;
        end;

        local v56;

        if v55 == nil then
            v56 = false;
        else
            v56 = v55 ~= false;
        end;

        if v56 ~= u28.TextWrapped then
            u28.TextWrapped = not u28.TextWrapped;
            local v57;

            if v55 then
                v57 = Enum.AutomaticSize.None;
            else
                v57 = Enum.AutomaticSize.X;
            end;

            u28.AutomaticSize = v57;
            u28.Size = UDim2.fromOffset(0, 30);
        end;

        local v58;

        if u30.step == "Lanes" then
            v58 = Kit.noticeBand();
        else
            v58 = nil;
        end;

        if v58 then
            v46 = v58.X + v58.W / 2;
            v47 = v58.Y;
            v44 = 44;
            v48 = 0;
        end;

        u23.Visible = v58 == nil and true or Kit.noticeTurn("Coach");

        if v58 ~= nil ~= (u30.over == true) then
            u30.over = v58 ~= nil;
            u23.BackgroundTransparency = not v58 and 0 or Kit.NoticeBand.PANEL;
            Kit.outlined(u28, v58 ~= nil);
        end;

        local v59;

        if v55 == nil or v55 == false then
            v59 = false;
        else
            v59 = v55.Split or v55.Low;
        end;

        Kit.overLanes("Coach", v59);

        if v55 then
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_floor_ret = math.floor(v55.Left.W - 80);
            u28.Size = UDim2_fromOffset(math.max(60, math_floor_ret), 60);
            u28.TextSize = math.max(Kit.MinText, v55.Left.W < 230 and 15 or 18);
        else
            u28.TextSize = math.max(Kit.MinText, 20);
        end;

        if u23.Size.Y.Offset ~= v44 then
            u23.Size = UDim2.fromOffset(0, v44);
        end;

        local v60 = (u30.step ~= "PickChair" or (v40 ~= "Reserve" or (not v39 or v48 ~= 1))) and 0 or v44 + 12;
        local v61 = (u30.step ~= "PickChair" or (v40 ~= "Chair" or not v39)) and 0 or v44 + 8;

        if v60 ~= u33 or v61 ~= u34 then
            u33 = v60;
            u34 = v61;
            local v62 = u6.Screens and u6.Screens.BandMenu;

            if v62 and v62.CoachRoom then
                v62.CoachRoom(v60, v61);
            end;
        end;

        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local v63 = u23.AbsoluteSize.X / math_max_ret;
        local math_max_ret2 = math.max(v63 / 2 + 8, Kit.Base.X - v63 / 2 - 8);
        local math_clamp_ret = math.clamp(v46, v63 / 2 + 8, math_max_ret2);
        u23.AnchorPoint = Vector2.new(0.5, v48);
        u23.Position = UDim2.fromOffset(math_clamp_ret, v47);
        u27.Text = v39 and (v48 == 1 and "▼" or "▲") or "♪";
    end;

    local function refreshText() -- Line: 326
        -- upvalues: u30 (copy), u31 (ref), u28 (copy)
        local v64 = u30.step and u31[u30.step];

        if v64 then
            u28.Text = v64.Text();
        end;
    end;

    local function hide() -- Line: 333
        -- upvalues: u30 (copy), u23 (copy), u33 (ref), u34 (ref), u6 (copy)
        u30.step = nil;
        u23.Visible = false;

        if u33 == 0 and u34 == 0 then
            return;
        end;

        u33 = 0;
        u34 = 0;
        local v65 = u6.Screens and u6.Screens.BandMenu;

        if v65 and v65.CoachRoom then
            v65.CoachRoom(0, 0);
        end;
    end;

    local function show(p66) -- Line: 339
        -- upvalues: u30 (copy), u31 (ref), u28 (copy), u23 (copy), place (copy), Kit (copy), u29 (copy)
        if u30.step == p66 then
            return;
        end;

        u30.step = p66;
        u30.shownAt = os.clock();
        u30.presses = 0;
        u30.kind = nil;
        local v67 = u30.step and u31[u30.step];

        if v67 then
            u28.Text = v67.Text();
        end;

        u23.Visible = true;
        place();

        if not Kit.Reduced() then
            u29.Scale = 0.8;
            Kit.tween(u29, Kit.Theme.Motion.Short, {
                Scale = 1
            }, Kit.Theme.Motion.EaseBack);
        end;

        Kit.sound("Tick");
    end;

    local function complete(u68) -- Line: 357
        -- upvalues: u8 (copy), track (copy), u7 (copy), u2 (ref), u5 (ref), u30 (copy), u33 (ref), u34 (ref), u6 (copy), Kit (copy), u29 (copy), u23 (copy)
        if not u8[u68] then
            u8[u68] = true;
            track(u68);
            task.spawn(function() -- Line: 90
                -- upvalues: u7 (ref), u68 (copy), u2 (ref), u5 (ref)
                local Call = u7.Actions.Call;
                local v69 = {
                    state = "Done"
                };
                local v70 = u68;
                local v71;

                if u2 and u2.CoachId then
                    local v72;
                    v72, v71 = pcall(u2.CoachId, v70);

                    if not v72 or type(v71) ~= "string" then
                        v71 = u5 .. v70;
                    end;
                else
                    v71 = u5 .. v70;
                end;

                v69.id = v71;
                pcall(Call, "Hint", v69);
            end);
        end;

        if u30.step == u68 then
            if u33 ~= 0 or u34 ~= 0 then
                u33 = 0;
                u34 = 0;
                local v73 = u6.Screens and u6.Screens.BandMenu;

                if v73 and v73.CoachRoom then
                    v73.CoachRoom(0, 0);
                end;
            end;

            Kit.sound("Confirm");

            if not Kit.Reduced() then
                Kit.tween(u29, Kit.Theme.Motion.Quick, {
                    Scale = 1.08
                });
                task.delay(0.15, function() -- Line: 364
                    -- upvalues: u30 (ref), u23 (ref)
                    if u30.step == nil then
                        u23.Visible = false;
                    end;
                end);
                u30.step = nil;

                return;
            end;

            u30.step = nil;
            u23.Visible = false;

            if u33 == 0 and u34 == 0 then
                return;
            end;

            u33 = 0;
            u34 = 0;
            local v74 = u6.Screens and u6.Screens.BandMenu;

            if v74 and v74.CoachRoom then
                v74.CoachRoom(0, 0);
            end;
        end;
    end;

    local function windowOpen(p75) -- Line: 376
        -- upvalues: u6 (copy)
        local v76 = u6.Windows[p75];
        local v77;

        if v76 == nil then
            v77 = false;
        else
            v77 = v76.IsOpen() and u6.Stack[#u6.Stack] == v76;
        end;

        return v77;
    end;

    local function gp() -- Line: 380
        -- upvalues: u7 (copy)
        return u7.Gameplay;
    end;

    local function running() -- Line: 383
        -- upvalues: u7 (copy)
        local Gameplay = u7.Gameplay;
        local success, result = pcall(function() -- Line: 387
            -- upvalues: Gameplay (copy)
            local v78 = Gameplay;

            if v78 then
                if Gameplay.Mode == "Practice" then
                    v78 = Gameplay.PracticeInfo and Gameplay.PracticeInfo();
                else
                    v78 = false;
                end;
            end;

            return v78;
        end);

        if success and (type(result) == "table" and result.Loop == "Improv") then
            return false;
        end;

        local v79;

        if Gameplay == nil then
            v79 = false;
        else
            v79 = Gameplay.Mode == "Practice" and true or Gameplay.Mode == "Performing";
        end;

        return v79;
    end;

    local function waitingIn() -- Line: 398
        -- upvalues: u7 (copy)
        local Gameplay = u7.Gameplay;

        if Gameplay then
            if Gameplay.Mode == "Performing" then
                Gameplay = Gameplay.Live;
            else
                Gameplay = false;
            end;
        end;

        if Gameplay and (Gameplay.Run and (type(Gameplay.FromT) == "number" and (Gameplay.Session and type(Gameplay.Session.StartTime) == "number"))) then
            return u7.Clock.ServerNow() - Gameplay.Session.StartTime < Gameplay.FromT - 3;
        end;

        return false;
    end;

    u31 = {
        PickChair = {
            Text = function() -- Line: 412, Name: Text
                -- upvalues: device (copy), u30 (copy), u7 (copy)
                local v80 = device();

                if u30.kind == "Reserve" then
                    if v80 == "Gamepad" then
                        local Input = u7.Input;
                        local success, result = pcall(function() -- Line: 114
                            -- upvalues: Input (copy)
                            return Input:PadLabel("ButtonA");
                        end);

                        return "Press " .. (not (success and (type(result) == "string" and result ~= "")) and "A" or result) .. " on Join now";
                    end;

                    local v81 = device();
                    local v82;

                    if v81 == "Touch" then
                        v82 = "Tap";
                    elseif v81 == "Gamepad" then
                        local Input = u7.Input;
                        local success, result = pcall(function() -- Line: 114
                            -- upvalues: Input (copy)
                            return Input:PadLabel("ButtonA");
                        end);
                        v82 = "Press " .. (not (success and (type(result) == "string" and result ~= "")) and "A" or result);
                    else
                        v82 = "Click";
                    end;

                    return v82 .. " Join now";
                end;

                if v80 == "Gamepad" then
                    local Input = u7.Input;
                    local success, result = pcall(function() -- Line: 114
                        -- upvalues: Input (copy)
                        return Input:PadLabel("ButtonA");
                    end);

                    return "Press " .. (not (success and (type(result) == "string" and result ~= "")) and "A" or result) .. " on an open chair";
                end;

                local v83 = device();
                local v84;

                if v83 == "Touch" then
                    v84 = "Tap";
                elseif v83 == "Gamepad" then
                    local Input = u7.Input;
                    local success, result = pcall(function() -- Line: 114
                        -- upvalues: Input (copy)
                        return Input:PadLabel("ButtonA");
                    end);
                    v84 = "Press " .. (not (success and (type(result) == "string" and result ~= "")) and "A" or result);
                else
                    v84 = "Click";
                end;

                return v84 .. " an open chair to join";
            end,

            Target = function() -- Line: 425, Name: Target
                -- upvalues: u6 (copy)
                local v85 = u6.Screens and u6.Screens.BandMenu;

                if v85 and v85.CoachTarget then
                    local v86, v87 = v85.CoachTarget();

                    if v86 then
                        local v88 = u6.Windows and u6.Windows.Band;
                        local v89 = v88 and v88.Body and v88.Body:FindFirstChild("DifficultyBar");
                        local v90 = nil;

                        if v87 == "Chair" then
                            return v86, v87, v90, v89;
                        end;

                        return v86, v87, v90, nil;
                    end;
                end;

                return nil, nil;
            end,

            Known = function() -- Line: 439, Name: Known
                -- upvalues: State (copy)
                local Profile = State.Profile;

                return (Profile and (Profile.Stats and tonumber(Profile.Stats.Songs)) or 0) > 0;
            end,

            Want = function() -- Line: 442, Name: Want
                -- upvalues: u6 (copy), State (copy)
                local Band = u6.Windows.Band;
                local v91;

                if Band == nil then
                    v91 = false;
                else
                    v91 = Band.IsOpen() and u6.Stack[#u6.Stack] == Band;
                end;

                if v91 then
                    if State.MyState() == "Audience" then
                        v91 = not State.EncoreOn();
                    else
                        v91 = false;
                    end;
                end;

                return v91;
            end,

            Done = function() -- Line: 445, Name: Done
                -- upvalues: State (copy)
                local v92 = State.MyState();

                return (v92 == "Queued" or v92 == "Active") and true or v92 == "Returning";
            end
        },
        Vote = {
            Text = function() -- Line: 451, Name: Text
                -- upvalues: device (copy), u7 (copy)
                if device() == "Gamepad" then
                    local Input = u7.Input;
                    local success, result = pcall(function() -- Line: 114
                        -- upvalues: Input (copy)
                        return Input:PadLabel("ButtonA");
                    end);

                    return "Press " .. (not (success and (type(result) == "string" and result ~= "")) and "A" or result) .. " on a song to vote";
                end;

                local v93 = device();
                local v94;

                if v93 == "Touch" then
                    v94 = "Tap";
                elseif v93 == "Gamepad" then
                    local Input = u7.Input;
                    local success, result = pcall(function() -- Line: 114
                        -- upvalues: Input (copy)
                        return Input:PadLabel("ButtonA");
                    end);
                    v94 = "Press " .. (not (success and (type(result) == "string" and result ~= "")) and "A" or result);
                else
                    v94 = "Click";
                end;

                return v94 .. " a song card to vote";
            end,

            Target = function() -- Line: 458, Name: Target
                -- upvalues: u6 (copy)
                local Vote = u6.Layers.Overlay:FindFirstChild("Vote");

                if not (Vote and (Vote:IsA("GuiObject") and Vote.Visible)) then
                    return nil;
                end;

                local Cards = Vote:FindFirstChild("Cards", true);
                local v95 = nil;

                if Cards then
                    for _, child in Cards:GetChildren() do
                        if child:IsA("GuiButton") and (child.Visible and (child.AbsoluteSize.X > 2 and (string.sub(child.Name, 1, 6) == "Option" and (child.AbsolutePosition.X >= Cards.AbsolutePosition.X - 12 and (not v95 or child.LayoutOrder < v95.LayoutOrder))))) then
                            v95 = child;
                        end;
                    end;
                end;

                return v95 or Vote, nil, Vote, nil, Vote:FindFirstChild("Head");
            end,

            Known = function() -- Line: 481, Name: Known
                return false;
            end,

            Want = function() -- Line: 484, Name: Want
                -- upvalues: u6 (copy), State (copy)
                local Vote = u6.Layers.Overlay:FindFirstChild("Vote");
                local v96;

                if State.Phase() == "Voting" and (State.MyVote() == nil and Vote ~= nil) then
                    v96 = Vote.Visible;

                    if v96 then
                        if #u6.Stack == 0 then
                            v96 = not u6.Playing;
                        else
                            v96 = false;
                        end;
                    end;
                else
                    v96 = false;
                end;

                return v96;
            end,

            Done = function() -- Line: 488, Name: Done
                -- upvalues: State (copy)
                return State.MyVote() ~= nil;
            end
        },
        Lanes = {
            Text = function() -- Line: 493, Name: Text
                -- upvalues: laneKeys (copy)
                local v97 = laneKeys();

                return not v97 and "Tap the four pads on the beat" or "Press " .. v97 .. " on the beat";
            end,

            Target = function() -- Line: 500, Name: Target
                return nil;
            end,

            Known = function() -- Line: 503, Name: Known
                -- upvalues: State (copy)
                local Profile = State.Profile;
                local Profile2 = State.Profile;
                local v98;

                if (Profile2 and (Profile2.Stats and tonumber(Profile2.Stats.Songs)) or 0) > 0 then
                    v98 = true;
                else
                    v98 = Profile and Profile.Ftue and Profile.Ftue.FirstNotes == true;
                end;

                return v98;
            end,

            Want = function() -- Line: 507, Name: Want
                -- upvalues: running (copy), u30 (copy), u6 (copy)
                local v99 = running();

                if v99 then
                    if os.clock() - u30.shownAt < 25 then
                        v99 = not u6.Layers.Overlay:FindFirstChild("SoloWords") and #u6.Stack == 0;
                    else
                        v99 = false;
                    end;
                end;

                return v99;
            end,

            Done = function() -- Line: 513, Name: Done
                -- upvalues: u30 (copy)
                local v100;

                if u30.step == "Lanes" then
                    v100 = u30.presses >= 4;
                else
                    v100 = false;
                end;

                return v100;
            end
        }
    };
    local u101 = { "Lanes", "PickChair", "Vote" };
    local success, result = pcall(function() -- Line: 523
        return require(script.Parent.Parent:WaitForChild("Gameplay", 5):WaitForChild("Input", 5));
    end);

    if success and (type(result) == "table" and result.Pressed) then
        result.Pressed:Connect(function(p102) -- Line: 527
            -- upvalues: u30 (copy), running (copy)
            if u30.step == "Lanes" and (running() and (p102 == "Rhythm" or p102 == "Improv")) then
                local v103 = u30;
                v103.presses = v103.presses + 1;
            end;
        end);
    else
        warn("[JBS UI] coach: no lane input signal; the Lanes step ends on its timer only");
    end;

    local u104 = nil;

    local function tick() -- Line: 537
        -- upvalues: State (copy), u7 (copy), u30 (copy), u23 (copy), u33 (ref), u34 (ref), u6 (copy), u31 (ref), complete (copy), place (copy), u101 (copy), u8 (copy), u2 (ref), u5 (ref), track (copy), running (copy), waitingIn (copy), u104 (ref), show (copy)
        if not State.Profile or u7.Settings.Get().Hints == false then
            if u30.step then
                u30.step = nil;
                u23.Visible = false;

                if u33 == 0 and u34 == 0 then
                    return;
                end;

                u33 = 0;
                u34 = 0;
                local v105 = u6.Screens and u6.Screens.BandMenu;

                if v105 and v105.CoachRoom then
                    v105.CoachRoom(0, 0);
                end;
            end;

            return;
        end;

        local v106 = u30.step and u31[u30.step];

        if v106 then
            if v106.Done() then
                complete(u30.step);

                return;
            end;

            if v106.Want() then
                place();

                return;
            end;

            u30.step = nil;
            u23.Visible = false;

            if u33 ~= 0 or u34 ~= 0 then
                u33 = 0;
                u34 = 0;
                local v107 = u6.Screens and u6.Screens.BandMenu;

                if v107 and v107.CoachRoom then
                    v107.CoachRoom(0, 0);
                end;
            end;
        end;

        for _, v in u101 do
            local v108 = u31[v];
            local v109;

            if u8[v] then
                v109 = true;
            else
                local Profile = State.Profile;

                if Profile then
                    if type(Profile.Hints) == "table" then
                        local Hints = Profile.Hints;
                        local v110;

                        if u2 and u2.CoachId then
                            local v111;
                            v111, v110 = pcall(u2.CoachId, v);

                            if not v111 or type(v110) ~= "string" then
                                v110 = u5 .. v;
                            end;
                        else
                            v110 = u5 .. v;
                        end;

                        Profile = Hints[v110];
                    else
                        Profile = false;
                    end;
                end;

                v109 = Profile == true and true or Profile == 1;
            end;

            if not v109 then
                if v108.Known() then
                    if not u8[v] then
                        u8[v] = true;
                        track(v);
                        task.spawn(function() -- Line: 90
                            -- upvalues: u7 (ref), v (copy), u2 (ref), u5 (ref)
                            local Call = u7.Actions.Call;
                            local v112 = {
                                state = "Done"
                            };
                            local v113 = v;
                            local v114;

                            if u2 and u2.CoachId then
                                local v115;
                                v115, v114 = pcall(u2.CoachId, v113);

                                if not v115 or type(v114) ~= "string" then
                                    v114 = u5 .. v113;
                                end;
                            else
                                v114 = u5 .. v113;
                            end;

                            v112.id = v114;
                            pcall(Call, "Hint", v112);
                        end);
                    end;
                elseif v == "Lanes" then
                    local v116 = u6.Screens and u6.Screens.Voting;

                    if running() and not (waitingIn() or v116 and (v116.BannerUp and v116.BannerUp("Prepare"))) then
                        if not u104 then
                            u104 = os.clock();
                            show(v);

                            return;
                        end;
                    else
                        u104 = nil;
                    end;
                elseif v108.Want() and not v108.Done() then
                    show(v);

                    return;
                end;
            end;
        end;
    end;

    task.spawn(function() -- Line: 584
        -- upvalues: u23 (copy), tick (copy)
        while u23.Parent do
            task.wait(0.15);
            local success2, result2 = pcall(tick);

            if not success2 then
                warn("[JBS UI] coach: " .. tostring(result2));
            end;
        end;
    end);

    local function onDevice() -- Line: 593
        -- upvalues: u30 (copy), u31 (ref), u28 (copy), place (copy)
        local v117 = u30.step and u31[u30.step];

        if v117 then
            u28.Text = v117.Text();
        end;

        if u30.step then
            task.defer(place);
        end;
    end;

    if u7.Input and u7.Input.DeviceChanged then
        u7.Input.DeviceChanged:Connect(onDevice);
    end;

    UserInputService.LastInputTypeChanged:Connect(onDevice);
    Kit.Resized:Connect(function() -- Line: 603
        -- upvalues: u30 (copy), place (copy)
        if u30.step then
            place();
        end;
    end);

    function u1.Active() -- Line: 609
        -- upvalues: u30 (copy)
        return u30.step;
    end;

    function u1.Reset() -- Line: 612
        -- upvalues: u8 (copy), u30 (copy), u23 (copy), u33 (ref), u34 (ref), u6 (copy)
        table.clear(u8);
        u30.step = nil;
        u23.Visible = false;

        if u33 == 0 and u34 == 0 then
            return;
        end;

        u33 = 0;
        u34 = 0;
        local v118 = u6.Screens and u6.Screens.BandMenu;

        if v118 and v118.CoachRoom then
            v118.CoachRoom(0, 0);
        end;
    end;

    u6.Coach = u1;

    if RunService:IsStudio() then
        u1.Dev = {
            Show = show,
            Hide = hide,
            State = u30,
            Steps = u31
        };
    end;
end;

return u1;