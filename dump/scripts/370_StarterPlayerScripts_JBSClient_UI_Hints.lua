-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Progression = require(Shared.Progression);
local success, result = pcall(require, Shared:FindFirstChild("ReturnHint"));

if not success then
    warn("[JBS UI] hints: no ReturnHint rules: " .. tostring(result));
    result = nil;
end;

local success2, result2 = pcall(function() -- Line: 36
    local Core = script.Parent.Parent:FindFirstChild("Core");

    if Core then
        Core = Core:FindFirstChild("FunnelReport");
    end;

    if Core then
        Core = require(Core);
    end;

    return Core;
end);

if not success2 or type(result2) ~= "table" then
    result2 = nil;
end;

local u1 = {};

function u1.Start(u2, u3) -- Line: 52
    -- upvalues: Players (copy), result2 (ref), Progression (copy), result (ref), u1 (copy)
    local Kit = u2.Kit;
    local State = u3.State;
    local LocalPlayer = Players.LocalPlayer;
    local u4 = {
        audience = 0,
        voting = 0,
        current = nil,
        lastShown = (-1 / 0),
        shownCount = 0,
        arrival = nil,
        joined = false,
        devReturning = nil,
        emphasis = false,
        shownIds = {},
        sent = {},
        started = os.clock(),
        reported = {}
    };

    local function prof() -- Line: 61
        -- upvalues: State (copy)
        return State.Profile;
    end;

    local function reportReturn(u5) -- Line: 66
        -- upvalues: u4 (copy), result2 (ref)
        pcall(function() -- Line: 67
            -- upvalues: u5 (copy), u4 (ref), result2 (ref)
            if u5 ~= "Shown" and u4.returnAnswered then
                return;
            end;

            local v6 = result2 and result2.ReturnJoinStep(u5);

            if v6 and result2.Step(v6) then
                table.insert(u4.reported, u5);

                if u5 ~= "Shown" then
                    u4.returnAnswered = true;
                end;
            end;
        end);
    end;

    local function saved(p7) -- Line: 82
        -- upvalues: State (copy)
        local Profile = State.Profile;

        return Profile and (type(Profile.Hints) == "table" and Profile.Hints[p7]) or nil;
    end;

    local function send(u8, u9) -- Line: 86
        -- upvalues: u3 (copy)
        task.spawn(function() -- Line: 87
            -- upvalues: u3 (ref), u8 (copy), u9 (copy)
            pcall(u3.Actions.Call, "Hint", {
                id = u8,
                state = u9
            });
        end);
    end;

    local function weeklyReady() -- Line: 91
        -- upvalues: State (copy), Progression (ref)
        local Profile = State.Profile;

        if Profile then
            Profile = Profile.Weekly;
        end;

        local v10 = Progression.WeekKey();

        if not Profile or Profile.Week ~= v10 then
            return false;
        end;

        for _, v in Progression.WeeklyChallenges(v10) do
            if (Profile.Progress and (Profile.Progress[v.Stat] or 0) or 0) >= v.Goal and not (Profile.Claimed and Profile.Claimed[v.Id]) then
                return true;
            end;
        end;

        return false;
    end;

    local function weeklyClaimedOnce() -- Line: 105
        -- upvalues: State (copy)
        local Profile = State.Profile;

        if Profile then
            Profile = Profile.Weekly;
        end;

        local v11;

        if Profile == nil or type(Profile.Claimed) ~= "table" then
            v11 = false;
        else
            v11 = next(Profile.Claimed) ~= nil;
        end;

        return v11;
    end;

    local function songsPlayed() -- Line: 110
        -- upvalues: State (copy)
        local Profile = State.Profile;

        return Profile and (Profile.Stats and Profile.Stats.Songs) or 0;
    end;

    local function readArrival() -- Line: 118
        -- upvalues: u4 (copy), u3 (copy), State (copy)
        if u4.arrival == nil and (u3.Settings.IsLoaded() and State.Profile) then
            local v12 = {
                Welcomed = u3.Settings.Get().Welcomed == true
            };
            local Profile = State.Profile;
            v12.Songs = tonumber(Profile and (Profile.Stats and Profile.Stats.Songs) or 0) or 0;
            u4.arrival = v12;
        end;
    end;

    readArrival();

    if u4.arrival == nil then
        task.spawn(function() -- Line: 125
            -- upvalues: u4 (copy), readArrival (copy)
            while u4.arrival == nil do
                task.wait(0.1);
                pcall(readArrival);
            end;
        end);
    end;

    local function returning() -- Line: 133
        -- upvalues: u4 (copy), u2 (copy), result (ref)
        if u4.devReturning ~= nil then
            return u4.devReturning;
        end;

        local v13 = u2.Screens and u2.Screens.AutoSeat;
        local arrival = u4.arrival;

        if result and (v13 and arrival) then
            return result.Returning(arrival.Welcomed, arrival.Songs, v13.Done == true, v13.SeatedAt ~= nil);
        end;

        return nil;
    end;

    local function openChairs() -- Line: 145
        -- upvalues: State (copy), result (ref)
        local v14 = State.Current and State.Current.Band;
        local OpenChairs = result.OpenChairs;
        local v15 = State.SavedSeats();

        if not v15 then
            if v14 then
                v15 = v14.Roster;
            else
                v15 = v14;
            end;
        end;

        if v14 then
            v14 = v14.Next;
        end;

        return OpenChairs(v15, v14);
    end;

    local function joinBandDue() -- Line: 150
        -- upvalues: u4 (copy), State (copy)
        local v16;

        if u4.shownIds.JoinBand == true then
            v16 = true;
        else
            v16 = false;
            local Profile = State.Profile;
            local v17;

            if Profile and type(Profile.Hints) == "table" then
                v17 = Profile.Hints.JoinBand or nil;
            else
                v17 = nil;
            end;

            if v17 ~= true then
                v16 = not u4.sent.JoinBand;

                if v16 then
                    local Profile2 = State.Profile;
                    v16 = (Profile2 and (Profile2.Stats and Profile2.Stats.Songs) or 0) == 0;
                end;
            end;
        end;

        return v16;
    end;

    local function returnSeen(p18) -- Line: 153
        -- upvalues: u2 (copy), u4 (copy), result (ref), State (copy)
        local u19 = u2.Screens and u2.Screens.AutoSeat;
        local success3, result3 = pcall(function() -- Line: 156
            -- upvalues: u19 (copy)
            local v20;

            if u19 == nil or u19.Holding == nil then
                v20 = false;
            else
                v20 = u19.Holding() == true;
            end;

            return v20;
        end);
        local v21 = {};
        local v22;

        if u4.devReturning == nil then
            local v23 = u2.Screens and u2.Screens.AutoSeat;
            local arrival = u4.arrival;

            if result and (v23 and arrival) then
                v22 = result.Returning(arrival.Welcomed, arrival.Songs, v23.Done == true, v23.SeatedAt ~= nil);
            else
                v22 = nil;
            end;
        else
            v22 = u4.devReturning;
        end;

        v21.Returning = v22;
        v21.Shown = u4.shownIds.ReturnJoin == true;
        v21.Joined = u4.joined;
        v21.Answered = u19 ~= nil and u19.Done == true and true or u4.devReturning ~= nil;
        v21.Since = os.clock() - u4.started;
        v21.Holding = success3 and result3;
        v21.Encore = State.EncoreOn();
        v21.State = State.MyState();
        local v24 = State.Current and State.Current.Band;
        local OpenChairs = result.OpenChairs;
        local v25 = State.SavedSeats();

        if not v25 then
            if v24 then
                v25 = v24.Roster;
            else
                v25 = v24;
            end;
        end;

        if v24 then
            v24 = v24.Next;
        end;

        v21.OpenChairs = OpenChairs(v25, v24);
        local v26;

        if u4.shownIds.JoinBand == true then
            v26 = true;
        else
            v26 = false;
            local Profile = State.Profile;
            local v27;

            if Profile and type(Profile.Hints) == "table" then
                v27 = Profile.Hints.JoinBand or nil;
            else
                v27 = nil;
            end;

            if v27 ~= true then
                v26 = not u4.sent.JoinBand;

                if v26 then
                    local Profile2 = State.Profile;
                    v26 = (Profile2 and (Profile2.Stats and Profile2.Stats.Songs) or 0) == 0;
                end;
            end;
        end;

        v21.OtherHint = v26;
        v21.Calm = p18;

        return v21;
    end;

    local u42 = {
        {
            Id = "JoinBand",
            Icon = "notes",
            Title = "Join the band",
            Text = "Open Band and pick any open chair. Every part is open to you.",
            Do = "Open Band",

            Action = function() -- Line: 171, Name: Action
                -- upvalues: u2 (copy)
                u2.Open("Band");
            end,

            When = function() -- Line: 174, Name: When
                -- upvalues: u4 (copy), State (copy), result (ref)
                local v28;

                if u4.audience >= 60 then
                    local Profile = State.Profile;

                    if (Profile and (Profile.Stats and Profile.Stats.Songs) or 0) == 0 then
                        v28 = not State.EncoreOn();

                        if v28 then
                            if result == nil then
                                v28 = true;
                            else
                                local v29 = State.Current and State.Current.Band;
                                local OpenChairs = result.OpenChairs;
                                local v30 = State.SavedSeats();

                                if not v30 then
                                    if v29 then
                                        v30 = v29.Roster;
                                    else
                                        v30 = v29;
                                    end;
                                end;

                                if v29 then
                                    v29 = v29.Next;
                                end;

                                v28 = OpenChairs(v30, v29) > 0;
                            end;
                        end;
                    else
                        v28 = false;
                    end;
                else
                    v28 = false;
                end;

                return v28;
            end,

            Done = function() -- Line: 178, Name: Done
                -- upvalues: State (copy)
                local v31 = State.MyState();
                local v32;

                if v31 == "Queued" or (v31 == "Active" or v31 == "Returning") then
                    v32 = true;
                else
                    local Profile = State.Profile;
                    v32 = (Profile and (Profile.Stats and Profile.Stats.Songs) or 0) > 0;
                end;

                return v32;
            end
        },
        {
            Id = "ReturnJoin",
            Local = true,
            Emphasis = true,
            Icon = "notes",
            Title = "Your chair is waiting!",
            Do = "Join the Band",

            Text = function() -- Line: 190, Name: Text
                -- upvalues: LocalPlayer (copy), result (ref)
                local v33 = LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
                local JazzClub = workspace:FindFirstChild("JazzClub");

                if JazzClub then
                    JazzClub = JazzClub:FindFirstChild("Exterior");
                end;

                if v33 then
                    v33 = v33.Position;
                end;

                return result.TextFor(v33, JazzClub and {
                    X0 = JazzClub:GetAttribute("StreetX0"),
                    X1 = JazzClub:GetAttribute("StreetX1"),
                    Z0 = JazzClub:GetAttribute("StreetZ0"),
                    Z1 = JazzClub:GetAttribute("StreetZ1")
                });
            end,

            Action = function() -- Line: 199, Name: Action
                -- upvalues: u2 (copy)
                u2.Open("Band");
            end,

            When = function() -- Line: 202, Name: When
                -- upvalues: result (ref), returnSeen (copy)
                local v34;

                if result == nil then
                    v34 = false;
                else
                    v34 = result.Check((returnSeen(true)));
                end;

                return v34;
            end,

            Done = function() -- Line: 206, Name: Done
                -- upvalues: result (ref), State (copy)
                local v35;

                if result == nil then
                    v35 = false;
                else
                    v35 = result.Done(State.MyState());
                end;

                return v35;
            end,

            Context = function() -- Line: 209, Name: Context
                -- upvalues: result (ref), State (copy)
                local v36;

                if result == nil or State.MyState() ~= "Audience" then
                    v36 = false;
                else
                    v36 = not State.EncoreOn();

                    if v36 then
                        local v37 = State.Current and State.Current.Band;
                        local OpenChairs = result.OpenChairs;
                        local v38 = State.SavedSeats();

                        if not v38 then
                            if v37 then
                                v38 = v37.Roster;
                            else
                                v38 = v37;
                            end;
                        end;

                        if v37 then
                            v37 = v37.Next;
                        end;

                        v36 = OpenChairs(v38, v37) > 0;
                    end;
                end;

                return v36;
            end
        },
        {
            Id = "Vote",
            Icon = "ballot",
            Title = "Vote for the next song",

            Text = function() -- Line: 217, Name: Text
                -- upvalues: u2 (copy)
                local v39 = u2.Ftue and u2.Ftue.Verb() or "Tap";

                if string.sub(v39, 1, 5) == "Press" then
                    return v39 .. " on one of the song cards. The audience votes too.";
                end;

                return v39 .. " one of the song cards. The audience votes too.";
            end,

            When = function() -- Line: 224, Name: When
                -- upvalues: u4 (copy)
                return u4.voting >= 6;
            end,

            Done = function() -- Line: 227, Name: Done
                -- upvalues: State (copy)
                return State.MyVote() ~= nil;
            end,

            Context = function() -- Line: 230, Name: Context
                -- upvalues: State (copy)
                return State.Phase() == "Voting";
            end
        },
        {
            Id = "Weekly",
            Icon = "trophy",
            Title = "A weekly reward is ready",
            Text = "Claim it in your Profile, under Challenges.",
            Do = "Claim it",

            Action = function() -- Line: 237, Name: Action
                -- upvalues: u2 (copy)
                u2.Open("Profile", {
                    Tab = "Daily"
                });
            end,

            When = weeklyReady,
            Done = weeklyClaimedOnce,
            Context = weeklyReady
        },
        {
            Id = "Cheer",
            Icon = "star",
            Title = "Cheer the band on",
            Text = "Use the reaction bar at the bottom. The band can see it.",

            When = function() -- Line: 248, Name: When
                return false;
            end,

            Done = function() -- Line: 253, Name: Done
                -- upvalues: u2 (copy)
                return (u2.Reacted or 0) > 0;
            end,

            Context = function() -- Line: 256, Name: Context
                -- upvalues: State (copy)
                return State.Phase() == "Performing";
            end
        },
        {
            Id = "Dance",
            Icon = "spark",
            Title = "Hit the dance floor",
            Text = "Head to the dance floor and dance to the band.",
            Do = "Dance",

            Action = function() -- Line: 264, Name: Action
                -- upvalues: u2 (copy)
                u2.Open("Dance");
            end,

            When = function() -- Line: 267, Name: When
                -- upvalues: State (copy), u4 (copy)
                local v40;

                if (State.MyState() == "Queued" and 75 or 150) <= u4.audience then
                    v40 = State.Phase() == "Performing";
                else
                    v40 = false;
                end;

                return v40;
            end,

            Done = function() -- Line: 272, Name: Done
                -- upvalues: LocalPlayer (copy)
                local v41;

                if LocalPlayer == nil then
                    v41 = false;
                else
                    v41 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "";
                end;

                return v41;
            end
        }
    };
    local u43 = Kit.panel({
        Name = "HintCard",
        Color = "Panel",
        Z = 55,
        Deco = true,
        Anchor = Vector2.new(0.5, 0),
        Pos = UDim2.new(0.5, 0, 0, Kit.TopInset + 12),
        Size = UDim2.new(1, -24, 0, 118),
        Parent = u2.Layers.Overlay
    });
    local UISizeConstraint = Kit.new("UISizeConstraint", {
        MaxSize = Vector2.new(540, 118),
        Parent = u43
    });

    local function cardWidth() -- Line: 282
        -- upvalues: Kit (copy)
        local math_min_ret = math.min(Kit.Base.X - 24, 540);

        if not Kit.Narrow then
            local v44 = Kit.Base.X - 2 * (12 + Kit.throwBarWidth() + 8);
            local math_max_ret = math.max(320, v44);
            math_min_ret = math.min(math_min_ret, math_max_ret);
        end;

        return math_min_ret;
    end;

    u43.Active = true;
    u43.Visible = false;
    local Frame = Kit.new("Frame", {
        Name = "IconSlot",
        BackgroundTransparency = 1,
        ZIndex = 57,
        Size = UDim2.fromOffset(56, 56),
        Position = UDim2.fromOffset(14, 14),
        Parent = u43
    });
    local u45 = Kit.text({
        Text = "",
        Font = "BodyBold",
        Size = 18,
        Color = "Accent",
        Z = 57,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, -90, 0, 26),
        Pos = UDim2.fromOffset(76, 12),
        Parent = u43
    });
    local u46 = Kit.text({
        Text = "",
        Size = 15,
        Color = "Text",
        Z = 57,
        Truncate = true,
        Dim = UDim2.new(1, -90, 0, 22),
        Pos = UDim2.fromOffset(76, 38),
        Parent = u43
    });
    local Frame2 = Kit.new("Frame", {
        Name = "Buttons",
        BackgroundTransparency = 1,
        ZIndex = 57,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -32, 1, -10),
        Size = UDim2.new(1, -108, 0, 46),
        Parent = u43
    }, { Kit.list(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Right) });
    local u47 = Kit.button({
        Name = "GotIt",
        Text = "Got it",
        Style = "Ghost",
        Order = 1,
        TextSize = 15,
        Z = 58,
        Size = UDim2.fromOffset(120, 46),
        Parent = Frame2,

        OnClick = function() -- Line: 299, Name: OnClick
            -- upvalues: u1 (ref)
            u1.Close("Dismissed");
        end
    });
    local u48 = Kit.button({
        Name = "Do",
        Text = "",
        Style = "Gold",
        Order = 2,
        TextSize = 15,
        Z = 58,
        Size = UDim2.fromOffset(170, 46),
        Parent = Frame2,

        OnClick = function() -- Line: 302, Name: OnClick
            -- upvalues: u4 (copy), u1 (ref)
            local current = u4.current;
            u1.Close("Done");

            if current and current.Action then
                current.Action();
            end;
        end
    });
    u47.Visible = true;
    u4.textLines = 1;
    u4.textLineH = 20;
    u4.fitToken = 0;

    local function fit() -- Line: 315
        -- upvalues: Kit (copy), u4 (copy), u46 (copy), Frame2 (copy), u47 (copy), u48 (copy), u43 (copy), UISizeConstraint (copy)
        local math_max_ret = math.max(55, Kit.MinTouch or 0);
        local v49 = u4.textLines <= 1 and 22 or u4.textLines * u4.textLineH + 2;
        u46.TextWrapped = u4.textLines > 1;
        u46.Size = UDim2.new(1, -90, 0, v49);
        Frame2.Size = UDim2.new(1, -108, 0, math_max_ret);
        u47.Size = UDim2.fromOffset(120, math_max_ret);
        u48.Size = UDim2.fromOffset(170, math_max_ret);
        u43.Size = UDim2.new(1, -24, 0, math_max_ret + 72 + v49 - 22);
        local Vector2_new = Vector2.new;
        local math_min_ret = math.min(Kit.Base.X - 24, 540);

        if not Kit.Narrow then
            local v50 = Kit.Base.X - 2 * (12 + Kit.throwBarWidth() + 8);
            local math_max_ret2 = math.max(320, v50);
            math_min_ret = math.min(math_min_ret, math_max_ret2);
        end;

        UISizeConstraint.MaxSize = Vector2_new(math_min_ret, math_max_ret + 72 + v49 - 22);
    end;

    fit();

    local function fitText() -- Line: 327
        -- upvalues: u4 (copy), Kit (copy), u46 (copy), fit (copy)
        local v51 = u4;
        v51.fitToken = v51.fitToken + 1;
        local fitToken = u4.fitToken;
        task.spawn(function() -- Line: 330
            -- upvalues: Kit (ref), u46 (ref), fitToken (copy), u4 (ref), fit (ref)
            local math_min_ret = math.min(Kit.Base.X - 24, 540);

            if not Kit.Narrow then
                local v52 = Kit.Base.X - 2 * (12 + Kit.throwBarWidth() + 8);
                local math_max_ret = math.max(320, v52);
                math_min_ret = math.min(math_min_ret, math_max_ret);
            end;

            local v53, v54 = Kit.lines(u46.Text, "Body", u46.TextSize, math_min_ret - 90);

            if fitToken == u4.fitToken then
                u4.textLines = math.min(v53, 3);
                u4.textLineH = v54;
                fit();
            end;
        end);
    end;

    Kit.Resized:Connect(function() -- Line: 339
        -- upvalues: u43 (copy), u4 (copy), Kit (copy), u46 (copy), fit (copy)
        if u43.Visible then
            local v55 = u4;
            v55.fitToken = v55.fitToken + 1;
            local fitToken = u4.fitToken;
            task.spawn(function() -- Line: 330
                -- upvalues: Kit (ref), u46 (ref), fitToken (copy), u4 (ref), fit (ref)
                local math_min_ret = math.min(Kit.Base.X - 24, 540);

                if not Kit.Narrow then
                    local v56 = Kit.Base.X - 2 * (12 + Kit.throwBarWidth() + 8);
                    local math_max_ret = math.max(320, v56);
                    math_min_ret = math.min(math_min_ret, math_max_ret);
                end;

                local v57, v58 = Kit.lines(u46.Text, "Body", u46.TextSize, math_min_ret - 90);

                if fitToken == u4.fitToken then
                    u4.textLines = math.min(v57, 3);
                    u4.textLineH = v58;
                    fit();
                end;
            end);
        end;
    end);

    local function setEmphasis(p59) -- Line: 346
        -- upvalues: u4 (copy), u2 (copy)
        if u4.emphasis == p59 then
            return;
        end;

        u4.emphasis = p59;
        local v60 = u2.Screens and u2.Screens.TopBar;

        if v60 and v60.EmphasizeJoin then
            local success3, result3 = pcall(v60.EmphasizeJoin, p59);

            if not success3 then
                warn("[JBS UI] hints: Join Band emphasis: " .. tostring(result3));
            end;
        end;
    end;

    function u1.Show(p61) -- Line: 360
        -- upvalues: fit (copy), u4 (copy), Frame (copy), Kit (copy), u45 (copy), u46 (copy), u48 (copy), u43 (copy), u2 (copy), u3 (copy), result2 (ref)
        fit();
        u4.current = p61;
        u4.shownAt = os.clock();
        u4.lastShown = u4.shownAt;
        local v62 = u4;
        v62.shownCount = v62.shownCount + 1;
        u4.shownIds[p61.Id] = true;
        Frame:ClearAllChildren();
        local v63 = Kit.icon(not Kit.isIcon(p61.Icon) and "note" or p61.Icon, Frame, 36, 57, "AccentBright");
        v63.AnchorPoint = Vector2.new(0.5, 0.5);
        v63.Position = UDim2.fromScale(0.5, 0.5);
        u45.Text = p61.Title;
        local v64;

        if type(p61.Text) == "function" then
            v64 = p61.Text();
        else
            v64 = p61.Text;
        end;

        u46.Text = v64;
        local v65 = u4;
        v65.fitToken = v65.fitToken + 1;
        local fitToken = u4.fitToken;
        task.spawn(function() -- Line: 330
            -- upvalues: Kit (ref), u46 (ref), fitToken (copy), u4 (ref), fit (ref)
            local math_min_ret = math.min(Kit.Base.X - 24, 540);

            if not Kit.Narrow then
                local v66 = Kit.Base.X - 2 * (12 + Kit.throwBarWidth() + 8);
                local math_max_ret = math.max(320, v66);
                math_min_ret = math.min(math_min_ret, math_max_ret);
            end;

            local v67, v68 = Kit.lines(u46.Text, "Body", u46.TextSize, math_min_ret - 90);

            if fitToken == u4.fitToken then
                u4.textLines = math.min(v67, 3);
                u4.textLineH = v68;
                fit();
            end;
        end);
        u48.Visible = p61.Do ~= nil;

        if p61.Do then
            Kit.setButtonText(u48, p61.Do);
        end;

        u43.Position = UDim2.new(0.5, 0, 0, Kit.TopInset + 12);
        u43.Visible = true;

        if not Kit.Reduced() then
            u43.Position = UDim2.new(0.5, 0, 0, Kit.TopInset - 20);
            Kit.tween(u43, Kit.Theme.Motion.Short, {
                Position = UDim2.new(0.5, 0, 0, Kit.TopInset + 12)
            });
        end;

        Kit.sound("Tick");
        local v69 = p61.Emphasis == true;

        if u4.emphasis ~= v69 then
            u4.emphasis = v69;
            local v70 = u2.Screens and u2.Screens.TopBar;

            if v70 and v70.EmphasizeJoin then
                local success3, result3 = pcall(v70.EmphasizeJoin, v69);

                if not success3 then
                    warn("[JBS UI] hints: Join Band emphasis: " .. tostring(result3));
                end;
            end;
        end;

        if not p61.Local then
            local Id = p61.Id;
            local u71 = "Shown";
            task.spawn(function() -- Line: 87
                -- upvalues: u3 (ref), Id (copy), u71 (copy)
                pcall(u3.Actions.Call, "Hint", {
                    id = Id,
                    state = u71
                });
            end);
        end;

        if p61.Id == "ReturnJoin" then
            local u72 = "Shown";
            pcall(function() -- Line: 67
                -- upvalues: u72 (copy), u4 (ref), result2 (ref)
                if u72 ~= "Shown" and u4.returnAnswered then
                    return;
                end;

                local v73 = result2 and result2.ReturnJoinStep(u72);

                if v73 and result2.Step(v73) then
                    table.insert(u4.reported, u72);

                    if u72 ~= "Shown" then
                        u4.returnAnswered = true;
                    end;
                end;
            end);
        end;
    end;

    function u1.Close(u74) -- Line: 397
        -- upvalues: u4 (copy), u43 (copy), u2 (copy), u3 (copy), result2 (ref)
        local current = u4.current;
        u4.current = nil;
        u43.Visible = false;

        if u4.emphasis ~= false then
            u4.emphasis = false;
            local v75 = u2.Screens and u2.Screens.TopBar;

            if v75 and v75.EmphasizeJoin then
                local success3, result3 = pcall(v75.EmphasizeJoin, false);

                if not success3 then
                    warn("[JBS UI] hints: Join Band emphasis: " .. tostring(result3));
                end;
            end;
        end;

        if current and u74 then
            u4.sent[current.Id] = true;

            if not current.Local then
                local Id = current.Id;
                task.spawn(function() -- Line: 87
                    -- upvalues: u3 (ref), Id (copy), u74 (copy)
                    pcall(u3.Actions.Call, "Hint", {
                        id = Id,
                        state = u74
                    });
                end);
            end;

            if current.Id == "ReturnJoin" then
                pcall(function() -- Line: 67
                    -- upvalues: u74 (copy), u4 (ref), result2 (ref)
                    if u74 ~= "Shown" and u4.returnAnswered then
                        return;
                    end;

                    local v76 = result2 and result2.ReturnJoinStep(u74);

                    if v76 and result2.Step(v76) then
                        table.insert(u4.reported, u74);

                        if u74 ~= "Shown" then
                            u4.returnAnswered = true;
                        end;
                    end;
                end);
            end;
        end;
    end;

    local function cardOpen() -- Line: 414
        -- upvalues: u2 (copy)
        local v77 = u2.Screens and u2.Screens.Toasts;
        local v78;

        if v77 == nil or v77.CardOpen == nil then
            v78 = false;
        else
            v78 = v77.CardOpen() == true;
        end;

        return v78;
    end;

    local function panelClash() -- Line: 422
        -- upvalues: Kit (copy), u2 (copy), u43 (copy)
        if not Kit.BottomPanelUp then
            return false;
        end;

        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local Overlay = u2.Layers.Overlay;
        local v79 = Kit.TopInset + 12 + u43.AbsoluteSize.Y / math_max_ret;
        local Vote = Overlay:FindFirstChild("Vote");
        local v80;

        if Vote == nil then
            v80 = false;
        else
            v80 = Vote:IsA("GuiObject") and Vote.Visible and (Vote.AbsolutePosition.Y - Overlay.AbsolutePosition.Y) / math_max_ret < v79 + 8;
        end;

        return v80;
    end;

    local function bannerUp() -- Line: 435
        -- upvalues: State (copy), u2 (copy)
        if State.EncoreOn() then
            return true;
        end;

        if u2.Layers.Overlay:FindFirstChild("SoloWords") then
            return true;
        end;

        local Banners = u2.Layers.Overlay:FindFirstChild("Banners");

        if Banners then
            for _, child in Banners:GetChildren() do
                if child:IsA("GuiObject") and child.Visible then
                    return true;
                end;
            end;
        end;

        return false;
    end;

    local function blocked() -- Line: 453
        -- upvalues: u3 (copy), u2 (copy), State (copy), panelClash (copy), bannerUp (copy)
        if u3.Settings.Get().Hints == false or not u2.Arrived then
            return true;
        end;

        if u2.Playing or (#u2.Stack > 0 or not State.Profile) then
            return true;
        end;

        local v81 = u2.Screens and u2.Screens.Toasts;
        local v82;

        if v81 == nil or v81.CardOpen == nil then
            v82 = false;
        else
            v82 = v81.CardOpen() == true;
        end;

        if v82 or (panelClash() or bannerUp()) then
            return true;
        end;

        if u2.Coach and (u2.Coach.Active and u2.Coach.Active() ~= nil) then
            return true;
        end;

        local v83 = u2.Layers.Modal:FindFirstChild("AfkBanner") or u2.Layers.Overlay:FindFirstChild("AfkBanner");
        local v84;

        if v83 == nil then
            v84 = false;
        else
            v84 = v83.Visible;
        end;

        return v84;
    end;

    local function tick(p85) -- Line: 472
        -- upvalues: State (copy), u4 (copy), u2 (copy), result (ref), u1 (ref), panelClash (copy), bannerUp (copy), u42 (copy), u3 (copy), blocked (copy)
        local v86 = State.MyState();
        local v87;

        if v86 ~= "Audience" and v86 ~= "Queued" or u2.Playing then
            v87 = u4.audience;
        else
            v87 = u4.audience + p85;
        end;

        u4.audience = v87;
        u4.voting = (State.Phase() ~= "Voting" or State.MyVote() ~= nil) and 0 or u4.voting + p85;

        if result and result.Done(v86) then
            u4.joined = true;
        end;

        local current = u4.current;

        if not current then
            for _, v in u42 do
                local Id = v.Id;
                local Profile = State.Profile;
                local v88;

                if Profile and type(Profile.Hints) == "table" then
                    v88 = Profile.Hints[Id] or nil;
                else
                    v88 = nil;
                end;

                if v88 ~= true and (not u4.sent[v.Id] and (State.Profile and v.Done())) then
                    u4.sent[v.Id] = true;

                    if not v.Local then
                        local Id2 = v.Id;
                        local u89 = "Done";
                        task.spawn(function() -- Line: 87
                            -- upvalues: u3 (ref), Id2 (copy), u89 (copy)
                            pcall(u3.Actions.Call, "Hint", {
                                id = Id2,
                                state = u89
                            });
                        end);

                        return;
                    end;
                end;
            end;

            if blocked() or (os.clock() - u4.started < 20 or (os.clock() - u4.lastShown < 90 or u4.shownCount >= 3)) then
                return;
            end;

            for _, v in u42 do
                local Id = v.Id;
                local Profile = State.Profile;
                local v90;

                if Profile and type(Profile.Hints) == "table" then
                    v90 = Profile.Hints[Id] or nil;
                else
                    v90 = nil;
                end;

                if v90 ~= true and not (u4.sent[v.Id] or (u4.shownIds[v.Id] or not v.When())) then
                    u1.Show(v);

                    return;
                end;
            end;

            return;
        end;

        if current.Done() then
            u1.Close("Done");

            return;
        end;

        if current.Context and not current.Context() or u2.Playing then
            u1.Close(nil);

            return;
        end;

        local v91 = u2.Screens and u2.Screens.Toasts;
        local v92;

        if v91 == nil or v91.CardOpen == nil then
            v92 = false;
        else
            v92 = v91.CardOpen() == true;
        end;

        if not (v92 or (panelClash() or bannerUp())) then
            if os.clock() - u4.shownAt > 15 then
                u1.Close("Ignored");
            end;

            return;
        end;

        u1.Close(nil);
        u4.shownIds[current.Id] = nil;
        u4.shownCount = math.max(0, u4.shownCount - 1);
    end;

    task.spawn(function() -- Line: 521
        -- upvalues: tick (copy)
        local os_clock_ret = os.clock();

        while true do
            local v93;

            while true do
                task.wait(1);
                v93 = os.clock();
                local success3, result3 = pcall(tick, v93 - os_clock_ret);

                if success3 then
                    break;
                end;

                warn("[JBS UI] hints: " .. tostring(result3));
                os_clock_ret = v93;
            end;

            os_clock_ret = v93;
        end;
    end);

    if Kit.BottomPanelChanged then
        Kit.BottomPanelChanged:Connect(function() -- Line: 535
            -- upvalues: tick (copy)
            task.delay(0.45, function() -- Line: 536
                -- upvalues: tick (ref)
                pcall(tick, 0);
            end);
        end);
    end;

    u3.Settings.Changed:Connect(function(p94) -- Line: 541
        -- upvalues: u4 (copy), u1 (ref)
        if p94 and (p94.Hints == false and u4.current) then
            u1.Close(nil);
        end;
    end);

    local function retext() -- Line: 547
        -- upvalues: u4 (copy), u46 (copy)
        local current = u4.current;

        if current and type(current.Text) == "function" then
            u46.Text = current.Text();
        end;
    end;

    if u3.Input and u3.Input.DeviceChanged then
        u3.Input.DeviceChanged:Connect(retext);
    end;

    game:GetService("UserInputService").LastInputTypeChanged:Connect(retext);
    Kit.Resized:Connect(function() -- Line: 557
        -- upvalues: fit (copy), u43 (copy), Kit (copy)
        fit();

        if u43.Visible then
            u43.Position = UDim2.new(0.5, 0, 0, Kit.TopInset + 12);
        end;
    end);

    function u1.Reset() -- Line: 564
        -- upvalues: u4 (copy), u3 (copy), State (copy)
        u4.sent = {};
        u4.shownIds = {};
        u4.shownCount = 0;
        u4.lastShown = (-1 / 0);
        local v95 = u3.Actions.Call("ResetHints", nil);
        local Profile = State.Profile;

        if v95 and (v95.ok and Profile) then
            Profile.Hints = {};
            pcall(function() -- Line: 572
                require(script.Parent.Parent.Gameplay.RhythmHUD).ResetTips();
            end);
        end;

        if v95 then
            v95 = v95.ok;
        end;

        return v95;
    end;

    function u1.DevState(p96) -- Line: 585
        -- upvalues: u4 (copy), u1 (ref), u3 (copy), blocked (copy), result (ref), returnSeen (copy), u2 (copy), State (copy)
        if game:GetService("RunService"):IsStudio() then
            if p96 == "returning" or (p96 == "first" or p96 == "auto") then
                local v97;

                if p96 == "auto" then
                    v97 = nil;
                else
                    v97 = p96 == "returning";
                end;

                u4.devReturning = v97;
            elseif p96 == "reset" then
                if u4.current and u4.current.Id == "ReturnJoin" then
                    u1.Close(nil);
                end;

                local sent = u4.sent;
                u4.shownIds.ReturnJoin = nil;
                sent.ReturnJoin = nil;
                u4.joined = false;
                u4.shownCount = 0;
                u4.lastShown = (-1 / 0);
                local started = u4.started;
                local v98 = os.clock() - 20;
                u4.started = math.min(started, v98);
            elseif p96 == "on" then
                u3.Settings.Set({
                    Hints = true
                }, true);
            end;
        end;

        local success3, result3 = pcall(blocked);
        local v99;

        if result then
            local v100;

            if success3 then
                v100 = not result3;
            else
                v100 = success3;
            end;

            v99 = returnSeen(v100);
        else
            v99 = nil;
        end;

        local v101, v102;

        if v99 then
            v101, v102 = result.Check(v99);
        else
            v102 = "NoRules";
            v101 = false;
        end;

        local v103 = u2.Screens and u2.Screens.AutoSeat;
        local v104 = u3.Settings.Get();
        local v105 = os.clock() - u4.lastShown;
        local v106 = {};
        v106.Current = u4.current and u4.current.Id;
        v106.ShownIds = table.clone(u4.shownIds);
        v106.Sent = table.clone(u4.sent);
        v106.ShownCount = u4.shownCount;
        local v107 = (os.clock() - u4.started) * 10;
        v106.SinceStart = math.floor(v107) / 10;
        local v108;

        if v105 < 1000000000 then
            v108 = math.floor(v105);
        else
            v108 = nil;
        end;

        v106.SinceLast = v108;
        v106.Audience = math.floor(u4.audience);

        if not success3 then
            result3 = tostring(result3);
        end;

        v106.Blocked = result3;
        v106.Emphasis = u4.emphasis;
        v106.Settings = {
            Hints = v104.Hints,
            Welcomed = v104.Welcomed
        };
        v106.Arrived = u2.Arrived == true;
        v106.Saved = State.Profile and State.Profile.Hints;
        local v109 = {
            Ok = v101 == true,
            Why = v102,
            Seen = v99,
            Arrival = u4.arrival
        };
        local v110;

        if v103 == nil then
            v110 = false;
        else
            v110 = v103.Done == true;
        end;

        v109.AutoSeatDone = v110;
        local v111;

        if v103 == nil then
            v111 = false;
        else
            v111 = v103.SeatedAt ~= nil;
        end;

        v109.SeatedOnJoin = v111;
        v109.DevReturning = u4.devReturning;
        v109.Reported = table.clone(u4.reported);
        v106.Return = v109;

        return v106;
    end;

    u2.Hints = u1;
end;

return u1;