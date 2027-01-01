-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ChallengeNews = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("ChallengeNews"));
local u2 = {
    News = function(p1) -- Line: 17, Name: News
        -- upvalues: ChallengeNews (copy)
        local Settings = p1.Settings;

        if p1.State.Profile and (not Settings.IsLoaded or Settings.IsLoaded()) then
            return ChallengeNews.Of(p1.State.Profile, Settings.Get(), workspace:GetServerTimeNow());
        end;

        return nil;
    end
};

function u2.Looked(p3) -- Line: 26
    -- upvalues: u2 (copy)
    local v4 = u2.News(p3);

    if v4 and (v4.NewDaily or v4.NewWeekly) then
        p3.Settings.Set({
            ChallengeDay = v4.Day,
            ChallengeWeek = v4.Week
        });
    end;
end;

function u2.New(u5, p6, p7) -- Line: 33
    local new = u5.new;
    local Theme = u5.Theme;
    local v8 = p7.Size or 20;
    local v9 = p7.Z or 8;
    local u10 = new("Frame", {
        Name = "AlertBadge",
        BorderSizePixel = 0,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = p7.Pos or UDim2.new(),
        Size = UDim2.fromOffset(v8, v8),
        ZIndex = v9 + 1,
        Paint = {
            BackgroundColor3 = "Danger"
        },
        Parent = p6
    }, { u5.corner(Theme.Radius.Pill) });
    local u11 = new("UIScale", {
        Scale = 1,
        Parent = u10
    });
    local u12 = new("Frame", {
        Name = "Ring",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        ZIndex = v9,
        Paint = {
            BackgroundColor3 = "Danger"
        },
        Parent = u10
    }, { u5.corner(Theme.Radius.Pill) });
    local u13 = new("UIScale", {
        Scale = 1,
        Parent = u12
    });
    new("Frame", {
        Name = "Face",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        ZIndex = v9 + 1,
        Paint = {
            BackgroundColor3 = "Danger"
        },
        Parent = u10
    }, { u5.corner(Theme.Radius.Pill), u5.stroke("Text", 1.5, 0.15) });
    u5.text({
        Name = "Mark",
        Text = "!",
        Font = "BodyBold",
        Size = 13,
        Color = "Text",
        Wrap = false,
        Dim = UDim2.fromScale(1, 1),
        X = Enum.TextXAlignment.Center,
        Parent = u10,
        Z = v9 + 2
    });
    local v14 = {
        Frame = u10
    };
    local u15 = nil;

    local function pulse() -- Line: 53
        -- upvalues: u15 (ref), u10 (copy), u5 (copy), u11 (copy), u12 (copy), u13 (copy), Theme (copy)
        local u16 = {};
        u15 = u16;
        task.spawn(function() -- Line: 56
            -- upvalues: u15 (ref), u16 (copy), u10 (ref), u5 (ref), u11 (ref), u12 (ref), u13 (ref), Theme (ref)
            while u15 == u16 and (u10.Parent and u10.Visible) do
                if u5.Reduced() then
                    u11.Scale = 1;
                    u12.BackgroundTransparency = 1;
                else
                    u13.Scale = 1;
                    u12.BackgroundTransparency = 0.4;
                    u5.tween(u13, 0.9750000000000001, {
                        Scale = 2
                    }, Theme.Motion.EaseSoft);
                    u5.tween(u12, 0.9750000000000001, {
                        BackgroundTransparency = 1
                    }, Theme.Motion.EaseSoft);
                    u5.tween(u11, Theme.Motion.Quick, {
                        Scale = 1.2
                    }, Theme.Motion.EaseSoft);
                    task.wait(Theme.Motion.Quick);
                    u5.tween(u11, Theme.Motion.Medium, {
                        Scale = 1
                    }, Theme.Motion.EaseSoft);
                end;

                task.wait(1.3 - Theme.Motion.Quick);
            end;

            if u15 == u16 then
                u15 = nil;
            end;
        end);
    end;

    function v14.Set(p17) -- Line: 75
        -- upvalues: u10 (copy), u15 (ref), u5 (copy), u11 (copy), u12 (copy), u13 (copy), Theme (copy)
        local v18 = p17 == true;

        if u10.Visible == v18 then
            return;
        end;

        u10.Visible = v18;

        if v18 then
            local u19 = {};
            u15 = u19;
            task.spawn(function() -- Line: 56
                -- upvalues: u15 (ref), u19 (copy), u10 (ref), u5 (ref), u11 (ref), u12 (ref), u13 (ref), Theme (ref)
                while u15 == u19 and (u10.Parent and u10.Visible) do
                    if u5.Reduced() then
                        u11.Scale = 1;
                        u12.BackgroundTransparency = 1;
                    else
                        u13.Scale = 1;
                        u12.BackgroundTransparency = 0.4;
                        u5.tween(u13, 0.9750000000000001, {
                            Scale = 2
                        }, Theme.Motion.EaseSoft);
                        u5.tween(u12, 0.9750000000000001, {
                            BackgroundTransparency = 1
                        }, Theme.Motion.EaseSoft);
                        u5.tween(u11, Theme.Motion.Quick, {
                            Scale = 1.2
                        }, Theme.Motion.EaseSoft);
                        task.wait(Theme.Motion.Quick);
                        u5.tween(u11, Theme.Motion.Medium, {
                            Scale = 1
                        }, Theme.Motion.EaseSoft);
                    end;

                    task.wait(1.3 - Theme.Motion.Quick);
                end;

                if u15 == u19 then
                    u15 = nil;
                end;
            end);

            return;
        end;

        u15 = nil;
        u11.Scale = 1;
        u13.Scale = 1;
        u12.BackgroundTransparency = 1;
    end;

    function v14.On() -- Line: 88
        -- upvalues: u10 (copy)
        return u10.Visible;
    end;

    return v14;
end;

return u2;