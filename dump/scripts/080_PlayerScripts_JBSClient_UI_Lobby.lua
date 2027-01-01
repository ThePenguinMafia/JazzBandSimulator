-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Progression = require(Shared.Progression);
local DanceFloor = require(Shared.DanceFloor);
local u1 = {};
local u2 = {
    Seated = "You have not pressed anything for a while. Press any key or tap I\'m here to keep your chair; otherwise your chair opens at the next song.",
    Queued = "You have not pressed anything for a while. Press any key or tap I\'m here to keep your reservation.",
    NoHits = "You did not play any notes in the last song. Play along in the next one to keep your chair: after two quiet songs in a row your chair opens."
};

function u1.Start(u3, u4) -- Line: 36
    -- upvalues: Players (copy), UserInputService (copy), u2 (copy), Progression (copy), u1 (copy), DanceFloor (copy), RunService (copy)
    local Kit = u3.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u4.State;
    local LocalPlayer = Players.LocalPlayer;
    local u5 = {
        inputs = 0,
        lastSent = 0,
        mouse = 0,
        warned = false,
        streak = 0,
        best = 0
    };

    local function report(p6) -- Line: 45
        -- upvalues: u4 (copy), u5 (copy)
        if u4.Mock or u5.inputs <= 0 then
            return;
        end;

        local os_clock_ret = os.clock();

        if not p6 and os_clock_ret - u5.lastSent < 8 then
            return;
        end;

        u5.lastSent = os_clock_ret;
        local math_min_ret = math.min(u5.inputs, 100000);
        u5.inputs = 0;
        task.spawn(function() -- Line: 56
            -- upvalues: u4 (ref), math_min_ret (copy)
            pcall(u4.Actions.Call, "Activity", {
                n = math_min_ret
            });
        end);
    end;

    local function counted() -- Line: 60
        -- upvalues: u5 (copy), u4 (copy)
        local v7 = u5;
        v7.inputs = v7.inputs + 1;

        if u5.warned and (os.clock() - u5.lastSent > 1 and not u4.Mock) then
            if u5.inputs <= 0 then
                return;
            end;

            u5.lastSent = os.clock();
            local math_min_ret = math.min(u5.inputs, 100000);
            u5.inputs = 0;
            task.spawn(function() -- Line: 56
                -- upvalues: u4 (ref), math_min_ret (copy)
                pcall(u4.Actions.Call, "Activity", {
                    n = math_min_ret
                });
            end);
        end;
    end;

    UserInputService.InputBegan:Connect(function(p8) -- Line: 66
        -- upvalues: u5 (copy), u4 (copy)
        local UserInputType = p8.UserInputType;

        if UserInputType == Enum.UserInputType.Keyboard or (UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.MouseButton2 or (UserInputType == Enum.UserInputType.Touch or string.find(UserInputType.Name, "Gamepad", 1, true)))) then
            local v9 = u5;
            v9.inputs = v9.inputs + 1;

            if u5.warned and (os.clock() - u5.lastSent > 1 and not u4.Mock) then
                if u5.inputs <= 0 then
                    return;
                end;

                u5.lastSent = os.clock();
                local math_min_ret = math.min(u5.inputs, 100000);
                u5.inputs = 0;
                task.spawn(function() -- Line: 56
                    -- upvalues: u4 (ref), math_min_ret (copy)
                    pcall(u4.Actions.Call, "Activity", {
                        n = math_min_ret
                    });
                end);
            end;
        end;
    end);
    UserInputService.InputChanged:Connect(function(p10) -- Line: 73
        -- upvalues: u5 (copy), u4 (copy)
        local UserInputType = p10.UserInputType;

        if UserInputType == Enum.UserInputType.MouseMovement then
            local v11 = u5;
            v11.mouse = v11.mouse + p10.Delta.Magnitude;

            if u5.mouse > 80 then
                u5.mouse = 0;
                local v12 = u5;
                v12.inputs = v12.inputs + 1;

                if u5.warned and (os.clock() - u5.lastSent > 1 and not u4.Mock) then
                    if u5.inputs <= 0 then
                        return;
                    end;

                    u5.lastSent = os.clock();
                    local math_min_ret = math.min(u5.inputs, 100000);
                    u5.inputs = 0;
                    task.spawn(function() -- Line: 56
                        -- upvalues: u4 (ref), math_min_ret (copy)
                        pcall(u4.Actions.Call, "Activity", {
                            n = math_min_ret
                        });
                    end);
                end;
            end;
        elseif UserInputType == Enum.UserInputType.MouseWheel then
            local v13 = u5;
            v13.inputs = v13.inputs + 1;

            if u5.warned and (os.clock() - u5.lastSent > 1 and not u4.Mock) then
                if u5.inputs <= 0 then
                    return;
                end;

                u5.lastSent = os.clock();
                local math_min_ret = math.min(u5.inputs, 100000);
                u5.inputs = 0;
                task.spawn(function() -- Line: 56
                    -- upvalues: u4 (ref), math_min_ret (copy)
                    pcall(u4.Actions.Call, "Activity", {
                        n = math_min_ret
                    });
                end);
            end;
        elseif string.find(UserInputType.Name, "Gamepad", 1, true) and p10.Position.Magnitude > 0.5 then
            local v14 = u5;
            v14.mouse = v14.mouse + 4;

            if u5.mouse > 80 then
                u5.mouse = 0;
                local v15 = u5;
                v15.inputs = v15.inputs + 1;

                if u5.warned and (os.clock() - u5.lastSent > 1 and not u4.Mock) then
                    if u5.inputs <= 0 then
                        return;
                    end;

                    u5.lastSent = os.clock();
                    local math_min_ret = math.min(u5.inputs, 100000);
                    u5.inputs = 0;
                    task.spawn(function() -- Line: 56
                        -- upvalues: u4 (ref), math_min_ret (copy)
                        pcall(u4.Actions.Call, "Activity", {
                            n = math_min_ret
                        });
                    end);
                end;
            end;
        end;
    end);
    task.spawn(function() -- Line: 91
        -- upvalues: report (copy)
        while true do
            task.wait(2);
            report(false);
        end;
    end);
    local u16 = Kit.panel({
        Name = "AfkBanner",
        Color = "Panel",
        Z = 60,
        Deco = true,
        Anchor = Vector2.new(0.5, 0),
        Pos = UDim2.new(0.5, 0, 0, Kit.TopInset + 12),
        Size = UDim2.new(1, -24, 0, 150),
        Parent = u3.Layers.Modal
    });
    new("UISizeConstraint", {
        MaxSize = Vector2.new(560, 150),
        Parent = u16
    });
    u16.Active = true;
    u16.Visible = false;
    u16:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 105
        -- upvalues: Kit (copy), u16 (copy)
        Kit.overLanes("Afk", u16.Visible);
    end);
    Kit.text({
        Text = "STILL THERE?",
        Font = "Display",
        Size = 24,
        Color = "Accent",
        Z = 62,
        Dim = UDim2.new(1, -40, 0, 30),
        Pos = UDim2.fromOffset(20, 12),
        Parent = u16
    });
    u5.afkText = Kit.text({
        Text = "",
        Size = 15,
        Color = "Text",
        Z = 62,
        Dim = UDim2.new(1, -230, 0, 80),
        Pos = UDim2.fromOffset(20, 46),
        Parent = u16,
        Y = Enum.TextYAlignment.Top
    });
    u5.afkTimer = Kit.text({
        Text = "",
        Font = "MonoBold",
        Size = 15,
        Color = "TextDim",
        Z = 62,
        Dim = UDim2.fromOffset(180, 22),
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, -20, 0, 16),
        X = Enum.TextXAlignment.Right,
        Parent = u16
    });
    Kit.button({
        Text = "I\'m here!",
        Style = "Gold",
        Z = 62,
        Anchor = Vector2.new(1, 1),
        Pos = UDim2.new(1, -20, 1, -16),
        Size = UDim2.fromOffset(180, 56),
        Parent = u16,

        OnClick = function() -- Line: 111, Name: OnClick
            -- upvalues: u5 (copy), u4 (copy), u16 (copy)
            local v17 = u5;
            v17.inputs = v17.inputs + 1;

            if u5.warned and (os.clock() - u5.lastSent > 1 and (not u4.Mock and u5.inputs > 0)) then
                u5.lastSent = os.clock();
                local math_min_ret = math.min(u5.inputs, 100000);
                u5.inputs = 0;
                task.spawn(function() -- Line: 56
                    -- upvalues: u4 (ref), math_min_ret (copy)
                    pcall(u4.Actions.Call, "Activity", {
                        n = math_min_ret
                    });
                end);
            end;

            if not u4.Mock and u5.inputs > 0 then
                u5.lastSent = os.clock();
                local math_min_ret = math.min(u5.inputs, 100000);
                u5.inputs = 0;
                task.spawn(function() -- Line: 56
                    -- upvalues: u4 (ref), math_min_ret (copy)
                    pcall(u4.Actions.Call, "Activity", {
                        n = math_min_ret
                    });
                end);
            end;

            u16.Visible = false;
            u5.warned = false;
        end
    });

    local function showAfk(p18) -- Line: 117
        -- upvalues: u5 (copy), u2 (ref), u16 (copy), Kit (copy)
        u5.warned = true;
        u5.afkReason = p18.Reason;
        local v19;

        if type(p18.Seconds) == "number" and p18.Seconds > 0 then
            v19 = os.clock() + p18.Seconds;
        else
            v19 = nil;
        end;

        u5.afkDeadline = v19;
        u5.afkText.Text = u2[p18.Reason] or "You have not pressed anything for a while. Press any key or tap I\'m here to keep your chair; otherwise your chair opens at the next song.";
        u5.afkTimer.Text = "";
        u16.Position = UDim2.new(0.5, 0, 0, Kit.TopInset + 12);
        u16.Visible = true;
        Kit.sound("SoloAlert");
    end;

    local function hideAfk() -- Line: 127
        -- upvalues: u5 (copy), u16 (copy)
        u5.warned = false;
        u16.Visible = false;
    end;

    task.spawn(function() -- Line: 131
        -- upvalues: u16 (copy), u5 (copy)
        while true do
            repeat
                task.wait(0.5);
            until u16.Visible and u5.afkDeadline;

            local v20 = u5.afkDeadline - os.clock();
            local math_max_ret = math.max(0, v20);
            u5.afkTimer.Text = math_max_ret <= 0 and "at the next song" or string.format("%d s", (math.ceil(math_max_ret)));
        end;
    end);

    local function myRoot() -- Line: 142
        -- upvalues: LocalPlayer (copy)
        local v21 = LocalPlayer and LocalPlayer.Character;
        local v22;

        if v21 then
            v22 = v21:FindFirstChild("HumanoidRootPart");
        else
            v22 = v21;
        end;

        if v21 then
            v21 = v21:FindFirstChildOfClass("Humanoid");
        end;

        return v22, v21;
    end;

    local function dancing() -- Line: 146
        -- upvalues: LocalPlayer (copy)
        local v23;

        if LocalPlayer == nil then
            v23 = false;
        else
            v23 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
        end;

        return v23;
    end;

    local function canDance() -- Line: 149
        -- upvalues: State (copy), u3 (copy)
        local v24 = State.MyState();
        local v25 = not u3.Playing;

        if v25 then
            if v24 == "Active" then
                v25 = false;
            else
                v25 = v24 ~= "Returning";
            end;
        end;

        return v25;
    end;

    u5.near = false;

    local function rankIndex(p26) -- Line: 158
        -- upvalues: Progression (ref)
        for i, v in Progression.Ranks do
            if v.Name == p26 then
                return i;
            end;
        end;

        return 1;
    end;

    local function usable(p27) -- Line: 167
        -- upvalues: State (copy), Progression (ref)
        local v28 = State.Profile or {};

        if p27.Pass then
            return State.HasPass(p27.Pass);
        end;

        if v28.Owned and v28.Owned[p27.Id] then
            return true;
        end;

        if p27.Price ~= 0 then
            return false;
        end;

        if not p27.Rank then
            return true;
        end;

        local Name = Progression.Rank(v28.Reputation or 0).Name;
        local v29 = 1;

        for i, v in Progression.Ranks do
            if v.Name == Name then
                v29 = i;
                break;
            end;
        end;

        local Rank = p27.Rank;
        local v30 = 1;

        for i, v in Progression.Ranks do
            if v.Name == Rank then
                v30 = i;
                break;
            end;
        end;

        return v30 <= v29;
    end;

    local u31 = u3.Window({
        Name = "Dance",
        Title = "Dance Floor",
        Subtitle = "Dance to the band, or ask someone for a dance.",
        MaxSize = Vector2.new(640, 600),

        OnOpen = function() -- Line: 186, Name: OnOpen
            -- upvalues: u1 (ref)
            u1.RefreshDance();
        end
    });
    local v32 = Kit.scroll({
        Name = "List",
        Kind = "List",
        Parent = u31.Body
    });
    v32.ZIndex = 7;
    Kit.pad(2, 10, 12, 2).Parent = v32;
    Kit.list(Enum.FillDirection.Vertical, 8).Parent = v32;
    u5.floorNote = Kit.text({
        Name = "FloorNote",
        Text = "Stand on the dance floor to dance.",
        Size = 15,
        Color = "AccentBright",
        Order = 0,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = v32
    });
    Kit.text({
        Text = "Styles",
        Font = "BodyBold",
        Size = 16,
        Order = 1,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 22),
        Parent = v32
    });
    u5.styleButtons = {};
    local v33 = 1;

    local function onFloor() -- Line: 155
        -- upvalues: u5 (copy)
        return u5.near == true;
    end;

    for _, v in Progression.Cosmetics do
        if v.Kind == "Dance" then
            v33 = v33 + 1;
            local v35 = Kit.button({
                Style = "Ghost",
                TextSize = 16,
                Z = 8,
                Name = v.Id,
                Text = v.Name,
                Size = UDim2.new(1, 0, 0, 52),
                Order = v33,
                Parent = v32,

                OnClick = function() -- Line: 201, Name: OnClick
                    -- upvalues: usable (copy), v (copy), u31 (copy), u3 (copy), u4 (copy)
                    if not usable(v) then
                        u31.Close(true);
                        u3.Open("Wardrobe", {
                            Tab = "Animations",
                            Item = v.Id
                        });

                        return;
                    end;

                    local v34 = u4.Actions.Call("Dance", {
                        id = v.Id
                    });

                    if v34 and v34.ok then
                        u31.Close(true);

                        return;
                    end;

                    if v34 and v34.err then
                        u3.Toast(v34.err, "Error");
                    end;
                end
            });
            u5.styleButtons[v.Id] = {
                Button = v35,
                Item = v
            };
        end;
    end;

    u5.stopBtn = Kit.button({
        Text = "Stop dancing",
        Style = "Danger",
        Order = 60,
        Z = 8,
        Size = UDim2.new(1, 0, 0, 52),
        Parent = v32,

        OnClick = function() -- Line: 218, Name: OnClick
            -- upvalues: u4 (copy), u31 (copy)
            u4.Actions.Call("Dance", {
                id = ""
            });
            u31.Close(true);
        end
    });

    function u1.RefreshDance() -- Line: 223
        -- upvalues: State (copy), u5 (copy), usable (copy), Kit (copy), LocalPlayer (copy), u3 (copy)
        local v36 = State.Profile and State.Profile.Equipped and State.Profile.Equipped.Dance;

        for i, v in u5.styleButtons do
            local v37 = usable(v.Item);
            local v38 = v.Item.Name .. (not v.Item.Blurb and "" or "  ·  " .. v.Item.Blurb);
            local setButtonText = Kit.setButtonText;
            local Button = v.Button;

            if not v37 then
                v38 = v.Item.Name .. "  ·  ♪ " .. Kit.Format.Number(v.Item.Price) .. " in the wardrobe";
            end;

            setButtonText(Button, v38);
            Kit.setStyle(v.Button, (LocalPlayer:GetAttribute("JBS_Dance") or "") == v.Item.Style and "Gold" or (i == v36 and "Secondary" or "Ghost"));
            local setEnabled = Kit.setEnabled;
            local Button2 = v.Button;
            local v39 = State.MyState();
            local v40 = not u3.Playing;

            if v40 then
                if v39 == "Active" then
                    v40 = false;
                else
                    v40 = v39 ~= "Returning";
                end;
            end;

            local v41;

            if v40 then
                v41 = u5.near == true or not v37;
            else
                v41 = not v37;
            end;

            setEnabled(Button2, v41);
        end;

        local stopBtn = u5.stopBtn;
        local v42;

        if LocalPlayer == nil then
            v42 = false;
        else
            v42 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
        end;

        stopBtn.Visible = v42;
        local floorNote = u5.floorNote;
        local v43 = u5.near ~= true;

        if v43 then
            local v44;

            if LocalPlayer == nil then
                v44 = false;
            else
                v44 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
            end;

            v43 = not v44;
        end;

        floorNote.Visible = v43;
    end;

    u5.danceBtn = Kit.button({
        Name = "DanceButton",
        Text = "Dance",
        Glyph = "spark",
        Style = "Ghost",
        TextSize = 15,
        Z = 5,
        Anchor = Vector2.new(0, 0.5),
        Pos = UDim2.new(0, 12, 0.6, 0),
        Size = UDim2.fromOffset(150, 52),
        Parent = u3.Layers.HUD,

        OnClick = function() -- Line: 237, Name: OnClick
            -- upvalues: LocalPlayer (copy), u4 (copy), u3 (copy)
            local v45;

            if LocalPlayer == nil then
                v45 = false;
            else
                v45 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
            end;

            if v45 then
                u4.Actions.Call("Dance", {
                    id = ""
                });

                return;
            end;

            u3.Open("Dance");
        end
    });
    u5.grooveBtn = Kit.button({
        Name = "GrooveButton",
        Text = "Tap the beat",
        Style = "Gold",
        TextSize = 14,
        Z = 5,
        Sound = false,
        Anchor = Vector2.new(0, 0.5),
        Pos = UDim2.new(0, 12, 0.6, 60),
        Size = UDim2.fromOffset(150, 52),
        Parent = u3.Layers.HUD,

        OnClick = function() -- Line: 244, Name: OnClick
            -- upvalues: u1 (ref)
            u1.GrooveTap();
        end
    });
    u5.grooveLbl = Kit.text({
        Text = "",
        Font = "MonoBold",
        Size = 15,
        Wrap = false,
        Color = "AccentBright",
        Z = 5,
        Dim = UDim2.fromOffset(0, 32),
        Auto = Enum.AutomaticSize.X,
        Anchor = Vector2.new(0, 0.5),
        Pos = UDim2.new(0, 170, 0.6, 60),
        Parent = u3.Layers.HUD
    });
    u5.grooveLbl.BackgroundTransparency = 0.15;
    Kit.paint(u5.grooveLbl, "BackgroundColor3", "Panel");
    Kit.corner(Theme.Radius.Pill).Parent = u5.grooveLbl;
    Kit.pad(0, 14, 0, 14).Parent = u5.grooveLbl;
    Kit.stroke("StrokeSoft", 1, 0.3).Parent = u5.grooveLbl;

    local function beatNow() -- Line: 254
        -- upvalues: u4 (copy), State (copy), Kit (copy), LocalPlayer (copy)
        local Gameplay = u4.Gameplay;

        if Gameplay then
            Gameplay = Gameplay.Live;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();

        if not Gameplay or State.Phase() ~= "Performing" then
            return (ServerTimeNow - (LocalPlayer:GetAttribute("JBS_DanceStart") or 0)) / 0.5172413793103449, 0.5172413793103449;
        end;

        local v46 = (ServerTimeNow - Gameplay.Session.StartTime) / Gameplay.Plan.SecPerBeat;

        return Kit.musicalBeat(Gameplay.Plan, v46), Kit.secPerBeatAt(Gameplay.Plan, v46) or Gameplay.Plan.SecPerBeat;
    end;

    function u1.GrooveTap() -- Line: 267
        -- upvalues: LocalPlayer (copy), beatNow (copy), u5 (copy), Kit (copy)
        local v47;

        if LocalPlayer == nil then
            v47 = false;
        else
            v47 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
        end;

        if not v47 then
            return;
        end;

        local v48, v49 = beatNow();
        local v50 = v48 - math.floor(v48 + 0.5);

        if math.abs(v50) * v49 <= 0.11 then
            local v51 = u5;
            v51.streak = v51.streak + 1;
            u5.best = math.max(u5.best, u5.streak);
            Kit.sound("Tick");
        else
            u5.streak = 0;
        end;

        u5.grooveLbl.Text = string.format("Groove x%d  (best %d)", u5.streak, u5.best);
    end;

    function u1.RefreshHud() -- Line: 282
        -- upvalues: State (copy), u3 (copy), Kit (copy), u5 (copy), LocalPlayer (copy)
        local v52 = State.MyState();
        local v53 = not u3.Playing;

        if v53 then
            if v52 == "Active" then
                v53 = false;
            else
                v53 = v52 ~= "Returning";
            end;
        end;

        if v53 then
            if State.MyState() == "Practice" then
                v53 = false;
            else
                v53 = not Kit.BottomPanelUp;

                if v53 then
                    v53 = u5.near == true;

                    if not v53 then
                        if LocalPlayer == nil then
                            v53 = false;
                        else
                            v53 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
                        end;
                    end;
                end;
            end;
        end;

        u5.danceBtn.Visible = v53;
        local setButtonText = Kit.setButtonText;
        local danceBtn = u5.danceBtn;
        local v54;

        if LocalPlayer == nil then
            v54 = false;
        else
            v54 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
        end;

        setButtonText(danceBtn, v54 and "Stop" or "Dance");
        local setStyle = Kit.setStyle;
        local danceBtn2 = u5.danceBtn;
        local v55;

        if LocalPlayer == nil then
            v55 = false;
        else
            v55 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
        end;

        setStyle(danceBtn2, v55 and "Gold" or "Ghost");
        local grooveBtn = u5.grooveBtn;
        local v56;

        if v53 then
            if LocalPlayer == nil then
                v56 = false;
            else
                v56 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
            end;
        else
            v56 = v53;
        end;

        grooveBtn.Visible = v56;
        local grooveLbl = u5.grooveLbl;

        if v53 then
            if LocalPlayer == nil then
                v53 = false;
            else
                v53 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
            end;
        end;

        grooveLbl.Visible = v53;
        local v57;

        if LocalPlayer == nil then
            v57 = false;
        else
            v57 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
        end;

        if not v57 then
            u5.streak = 0;
            u5.grooveLbl.Text = "Tap on the beat!";
        end;
    end;

    State.Changed:Connect(u1.RefreshHud);

    if Kit.BottomPanelChanged then
        Kit.BottomPanelChanged:Connect(u1.RefreshHud);
    end;

    u1.OnFloor = onFloor;
    task.spawn(function() -- Line: 307
        -- upvalues: DanceFloor (ref), LocalPlayer (copy), u5 (copy), u1 (ref), u31 (copy)
        local v58 = nil;

        while true do
            if not (v58 and v58.Parent) then
                v58 = DanceFloor.Find();
            end;

            local v59 = DanceFloor.PlayerNear(LocalPlayer, v58);

            if v59 ~= u5.near then
                u5.near = v59;
                u1.RefreshHud();

                if u31.IsOpen() then
                    u1.RefreshDance();
                end;
            end;

            task.wait(0.25);
        end;
    end);

    if LocalPlayer then
        LocalPlayer:GetAttributeChangedSignal("JBS_Dance"):Connect(function() -- Line: 325
            -- upvalues: u1 (ref), u31 (copy)
            u1.RefreshHud();

            if u31.IsOpen() then
                u1.RefreshDance();
            end;
        end);
    end;

    local u60 = 0;
    RunService.Heartbeat:Connect(function(p61) -- Line: 334
        -- upvalues: LocalPlayer (copy), u60 (ref), u4 (copy)
        local v62;

        if LocalPlayer == nil then
            v62 = false;
        else
            v62 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
        end;

        if not v62 then
            u60 = 0;

            return;
        end;

        local v63 = LocalPlayer and LocalPlayer.Character;

        if v63 then
            v63:FindFirstChild("HumanoidRootPart");
        end;

        if v63 then
            v63 = v63:FindFirstChildOfClass("Humanoid");
        end;

        if v63 and (v63.MoveDirection.Magnitude > 0.1 or v63.Jump) then
            u60 = u60 + p61;

            if u60 > 0.5 then
                u60 = -5;
                task.spawn(function() -- Line: 344
                    -- upvalues: u4 (ref)
                    u4.Actions.Call("Dance", {
                        id = ""
                    });
                end);
            end;
        elseif u60 > 0 then
            u60 = 0;
        end;
    end);
    local u64 = u3.Window({
        Name = "Diner",
        Title = "The Diner",
        Subtitle = "On the house.",
        MaxSize = Vector2.new(760, 560)
    });
    local v65 = Kit.scroll({
        Name = "Menu",
        Kind = "List",
        Size = UDim2.new(1, 0, 1, -70),
        Parent = u64.Body
    });
    v65.ZIndex = 7;
    Kit.pad(2, 10, 8, 2).Parent = v65;
    local v66 = Kit.grid(UDim2.fromOffset(160, 176), 10);
    v66.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    v66.Parent = v65;

    local function foodPicture(p67, u68) -- Line: 364
        -- upvalues: new (copy), Kit (copy), RunService (ref)
        local v69, v70, v71, v72 = pcall(function() -- Line: 365
            -- upvalues: u68 (copy)
            return require(script.Parent.Parent.Gameplay.FoodProps).Display(u68);
        end);

        if not (v69 and v70) then
            warn("[JBS UI] food picture " .. u68.Id .. ": " .. tostring(v70));

            return;
        end;

        local u73 = new("Camera", {
            FieldOfView = 26
        });
        local u74 = new("ViewportFrame", {
            Name = "Picture",
            BackgroundTransparency = 1,
            ZIndex = 9,
            Active = false,
            LightDirection = Vector3.new(0.5, -0.9, 0.75),
            Position = UDim2.fromOffset(6, 6),
            Size = UDim2.new(1, -12, 0, 122),
            Ambient = Color3.fromRGB(150, 138, 128),
            LightColor = Color3.fromRGB(255, 240, 220),
            CurrentCamera = u73,
            Parent = p67
        });
        u73.Parent = u74;
        v70.Parent = u74;
        local v75 = math.max(v71 * 0.95 + v72 * 0.36, v72 * 1.1, 0.8) / 2 / 0.23086819112556312 + v72 * 0.3;
        local Vector3_new_ret = Vector3.new(0, v71 / 2, 0);
        local CFrame_lookAt_ret = CFrame.lookAt(Vector3_new_ret + CFrame.Angles(-0.3839724354387525, 0, 0):VectorToWorldSpace((Vector3.new(0, 0, v75))), Vector3_new_ret);

        local function turn(p76) -- Line: 383
            -- upvalues: u73 (copy), Vector3_new_ret (copy), CFrame_lookAt_ret (copy)
            u73.CFrame = CFrame.new(Vector3_new_ret) * CFrame.Angles(0, math.rad(200 + p76), 0) * CFrame.new(-Vector3_new_ret) * CFrame_lookAt_ret;
        end;

        u73.CFrame = CFrame.new(Vector3_new_ret) * CFrame.Angles(0, 3.490658503988659, 0) * CFrame.new(-Vector3_new_ret) * CFrame_lookAt_ret;
        local u77 = false;

        local function spin() -- Line: 388
            -- upvalues: u77 (ref), Kit (ref), u74 (copy), u73 (copy), Vector3_new_ret (copy), CFrame_lookAt_ret (copy), RunService (ref)
            if u77 or Kit.Reduced() then
                return;
            end;

            u77 = true;
            local os_clock_ret = os.clock();

            while os.clock() - os_clock_ret < 1.6 and u74.Parent do
                local v78 = 360 * (1 - (1 - (os.clock() - os_clock_ret) / 1.6) ^ 3);
                u73.CFrame = CFrame.new(Vector3_new_ret) * CFrame.Angles(0, math.rad(200 + v78), 0) * CFrame.new(-Vector3_new_ret) * CFrame_lookAt_ret;
                RunService.RenderStepped:Wait();
            end;

            u73.CFrame = CFrame.new(Vector3_new_ret) * CFrame.Angles(0, 3.490658503988659, 0) * CFrame.new(-Vector3_new_ret) * CFrame_lookAt_ret;
            u77 = false;
        end;

        p67.MouseEnter:Connect(spin);
        p67.SelectionGained:Connect(spin);
    end;

    for i, v in Progression.DinerMenu do
        local v79 = new("TextButton", {
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            ZIndex = 8,
            Selectable = true,
            Name = v.Id,
            LayoutOrder = i,
            SelectionImageObject = Kit.SelectionRing,
            Paint = {
                BackgroundColor3 = "PanelLift"
            },
            Parent = v65
        }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("StrokeSoft", 1.5, 0.4) });
        foodPicture(v79, v);
        Kit.text({
            Font = "BodyBold",
            Size = 15,
            Z = 9,
            Text = v.Name,
            Dim = UDim2.new(1, -16, 0, 40),
            Pos = UDim2.fromOffset(8, 130),
            X = Enum.TextXAlignment.Center,
            Parent = v79
        });
        v79.Activated:Connect(function() -- Line: 411
            -- upvalues: Kit (copy), u4 (copy), v (copy), u3 (copy), u64 (copy)
            Kit.sound("Coin");
            local v80 = u4.Actions.Call("Food", {
                id = v.Id
            });

            if not (v80 and v80.ok) then
                if v80 and v80.err then
                    u3.Toast(v80.err, "Error");
                end;

                return;
            end;

            u3.Toast("Enjoy your " .. string.lower(v.Name) .. "!", "Success");
            u64.Close(true);
        end);
    end;

    Kit.button({
        Text = "Put it down",
        Style = "Ghost",
        Z = 8,
        Anchor = Vector2.new(1, 1),
        Pos = UDim2.new(1, 0, 1, 0),
        Size = UDim2.fromOffset(200, 56),
        Parent = u64.Body,

        OnClick = function() -- Line: 422, Name: OnClick
            -- upvalues: u4 (copy), u64 (copy)
            u4.Actions.Call("Food", {
                id = ""
            });
            u64.Close(true);
        end
    });
    State.Notified:Connect(function(p81) -- Line: 428
        -- upvalues: showAfk (copy), u5 (copy), u16 (copy)
        if type(p81) ~= "table" then
            return;
        end;

        if p81.Kind == "AfkWarn" then
            showAfk(p81);

            return;
        end;

        if p81.Kind == "AfkClear" or p81.Kind == "AfkMoved" then
            u5.warned = false;
            u16.Visible = false;
        end;
    end);

    if u3.Screens then
        u3.Screens.Lobby = {
            OnGameplay = function() -- Line: 440, Name: OnGameplay
                -- upvalues: u1 (ref)
                u1.RefreshHud();
            end
        };
    end;

    Kit.Resized:Connect(function() -- Line: 444
        -- upvalues: u16 (copy), Kit (copy)
        u16.Position = UDim2.new(0.5, 0, 0, Kit.TopInset + 12);
    end);
    u1.RefreshHud();
end;

return u1;