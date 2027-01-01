-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ArrivalHold = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("ArrivalHold"));
local u1 = {};

function u1.Start(u2, p3) -- Line: 23
    -- upvalues: RunService (copy), ArrivalHold (copy), u1 (copy)
    local Kit = u2.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local Audio = p3.Audio;
    local u4 = nil;

    local function loaded() -- Line: 29
        -- upvalues: Audio (copy)
        local success, result = pcall(function() -- Line: 30
            -- upvalues: Audio (ref)
            return Audio:Status();
        end);

        if success then
            if type(result) == "table" then
                success = result.State == "Ready";
            else
                success = false;
            end;
        end;

        return success;
    end;

    local function drawRing(u5) -- Line: 37
        -- upvalues: new (copy), Kit (copy), Theme (copy), RunService (ref)
        local function circle(p6, p7, p8, p9) -- Line: 38
            -- upvalues: new (ref), u5 (copy), Kit (ref), Theme (ref)
            return new("Frame", {
                BackgroundTransparency = 1,
                ZIndex = 92,
                Name = p6,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(22, 22),
                Parent = u5
            }, { Kit.corner(Theme.Radius.Pill), Kit.stroke(p7, p8, p9) });
        end;

        local u10 = circle("Track", "TextDim", 3, 0.75);
        local u11 = circle("Spinner", "AccentBright", 3, 0);
        local u12 = new("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.3, 0),
                NumberSequenceKeypoint.new(0.75, 1),
                NumberSequenceKeypoint.new(1, 1)
            }),
            Parent = u11:FindFirstChildOfClass("UIStroke")
        });
        local u13 = RunService.Heartbeat:Connect(function() -- Line: 50
            -- upvalues: u12 (copy), Kit (ref)
            u12.Rotation = os.clock() * (Kit.Reduced() and 120 or 320) % 360;
        end);
        u5.Destroying:Once(function() -- Line: 53
            -- upvalues: u13 (copy)
            u13:Disconnect();
        end);

        return function() -- Line: 56
            -- upvalues: u13 (copy), u10 (copy), u11 (copy), Kit (ref)
            u13:Disconnect();

            for _, v in { u10, u11 } do
                Kit.tween(v:FindFirstChildOfClass("UIStroke"), 0.15, {
                    Transparency = 1
                });
            end;
        end;
    end;

    local function drawCheck(p14) -- Line: 65
        -- upvalues: new (copy), Kit (copy), Theme (copy)
        local v15 = new("Frame", {
            Name = "Check",
            BorderSizePixel = 0,
            ZIndex = 93,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(28, 28),
            Paint = {
                BackgroundColor3 = "Success"
            },
            Parent = p14
        }, { Kit.corner(Theme.Radius.Pill) });

        for _, v in { { 0.36, 0.58, 0.28, 45 }, { 0.58, 0.49, 0.48, -48 } } do
            new("Frame", {
                Name = "Tick",
                BorderSizePixel = 0,
                ZIndex = 94,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(v[1], v[2]),
                Size = UDim2.new(v[3], 0, 0, 4),
                Rotation = v[4],
                Paint = {
                    BackgroundColor3 = "OnGold"
                },
                Parent = v15
            }, { Kit.corner(Theme.Radius.Pill) });
        end;

        local v16 = new("UIScale", {
            Scale = 0.3,
            Parent = v15
        });
        Kit.tween(v16, 0.3, {
            Scale = 1
        }, Theme.Motion.EaseBack);
    end;

    local function show(u17, u18) -- Line: 80
        -- upvalues: u2 (copy), u4 (ref), drawRing (copy), drawCheck (copy), Kit (copy)
        local Toasts = u2.Screens.Toasts;

        if u4 or not (Toasts and Toasts.Status) then
            return false;
        end;

        local u19 = Toasts.Status("Songs are still loading");
        u4 = {
            State = "Loading",
            Card = u19
        };
        local u20 = drawRing(u19.Icon);
        task.spawn(function() -- Line: 88
            -- upvalues: u18 (copy), u19 (copy), u17 (copy), u4 (ref), u20 (copy), drawCheck (ref), Kit (ref)
            local v21 = u18 or os.clock();
            local os_clock_ret = os.clock();

            while u19.Holder.Parent and os.clock() - v21 < 150 do
                if os.clock() - os_clock_ret >= 1.2 and u17() then
                    u4.State = "Loaded";
                    u20();
                    drawCheck(u19.Icon);
                    u19.SetText("Songs are loaded");
                    Kit.sound("Tick");
                    task.wait(1.8);
                    break;
                end;

                task.wait(0.2);
            end;

            u19.Close();
            u4 = nil;
        end);

        return true;
    end;

    local function showOrHold(u22) -- Line: 111
        -- upvalues: u2 (copy), ArrivalHold (ref), show (copy)
        local os_clock_ret = os.clock();
        local AutoSeat = u2.Screens.AutoSeat;

        return AutoSeat and (AutoSeat.Later and AutoSeat.Later("Loading", function() -- Line: 114
            -- upvalues: ArrivalHold (ref), u22 (copy), os_clock_ret (copy), show (ref)
            if ArrivalHold.Keep("Loading", {
                Loading = not u22(),
                Left = 150 - (os.clock() - os_clock_ret)
            }) then
                return show(u22, os_clock_ret);
            end;

            return false;
        end)) and "Held" or show(u22);
    end;

    function u1.Rehearse(p23) -- Line: 127
        -- upvalues: showOrHold (copy)
        local u24 = os.clock() + (tonumber(p23) or 5);

        return showOrHold(function() -- Line: 129
            -- upvalues: u24 (copy)
            return u24 <= os.clock();
        end);
    end;

    function u1.DevState() -- Line: 133
        -- upvalues: u4 (ref), Audio (copy)
        local v25 = {
            Open = u4 ~= nil
        };
        v25.State = u4 and u4.State;
        local v26;

        if u4 == nil then
            v26 = false;
        else
            v26 = u4.Card.Holder.Visible;
        end;

        v25.Visible = v26;
        local success, result = pcall(function() -- Line: 30
            -- upvalues: Audio (ref)
            return Audio:Status();
        end);

        if success then
            if type(result) == "table" then
                success = result.State == "Ready";
            else
                success = false;
            end;
        end;

        v25.Loaded = success;

        return v25;
    end;

    if Audio and Audio.Status then
        showOrHold(loaded);
    end;
end;

return u1;