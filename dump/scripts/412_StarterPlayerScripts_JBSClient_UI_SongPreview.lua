-- Decompiled with Potassium's decompiler.

local u1 = {
    WORDS = {
        Idle = "Preview",
        Playing = "Stop",
        Loading = "Loading...",
        Retry = "Try again"
    },
    LOAD_FOR = 15,
    RETRY_EVERY = 0.5,
    NO_PREVIEW = "Previews are not available right now.",
    Spawn = task.spawn
};

function u1.Label(p2) -- Line: 26
    -- upvalues: u1 (copy)
    return u1.WORDS[p2] or u1.WORDS.Idle;
end;

function u1.Progress(p3, p4, p5) -- Line: 31
    local v6 = tonumber(p3);
    local v7 = tonumber(p4);
    local v8 = tonumber(p5);

    return not (v6 and (v7 and (v8 and v8 > v7))) and 0 or math.clamp((v6 - v7) / (v8 - v7), 0, 1);
end;

function u1.IsLoading(p9, p10) -- Line: 40
    if p10 == "Loading" then
        return true;
    end;

    local v11;

    if type(p9) == "string" then
        v11 = string.find(string.lower(p9), "loading", 1, true) ~= nil;
    else
        v11 = false;
    end;

    return v11;
end;

function u1.IsPlaying(p12, p13) -- Line: 48
    local v14;

    if type(p12) == "table" and (p12.Kind == "Preview" and p13 ~= nil) then
        v14 = p12.SongId == p13;
    else
        v14 = false;
    end;

    return v14;
end;

function u1.PressAction(p15, p16) -- Line: 53
    return (p15 == "Playing" or p15 == "Loading") and "Stop" or (p16 ~= nil and "Start" or nil);
end;

function u1.Tries() -- Line: 61
    -- upvalues: u1 (copy)
    return math.ceil(u1.LOAD_FOR / u1.RETRY_EVERY) + 1;
end;

function u1.new(u17, u18, u19, u20) -- Line: 68
    -- upvalues: u1 (copy)
    local Kit = u17.Kit;
    local u21 = {
        State = "Idle",
        SongId = nil,
        Token = 0,
        Start = nil,
        Fill = 0
    };
    local Frame = Kit.new("Frame", {
        Name = "PreviewBar",
        BorderSizePixel = 0,
        BackgroundTransparency = 0.55,
        Visible = false,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 10, 1, -5),
        Size = UDim2.new(1, -20, 0, 4),
        BackgroundColor3 = Color3.new(0, 0, 0),
        ZIndex = (u19.ZIndex or 1) + 2,
        Parent = u19
    }, { Kit.corner(Kit.Theme.Radius.Pill) });
    local Frame2 = Kit.new("Frame", {
        Name = "Fill",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0, 1),
        ZIndex = (u19.ZIndex or 1) + 3,
        Paint = {
            BackgroundColor3 = "AccentBright"
        },
        Parent = Frame
    }, { Kit.corner(Kit.Theme.Radius.Pill) });
    Frame:SetAttribute("OverlapOK", true);
    u21.Bar = Frame;

    local function gameplay() -- Line: 83
        -- upvalues: u18 (copy)
        local v22 = u18 and u18.Gameplay;

        if type(v22) == "table" then
            return v22;
        end;

        return nil;
    end;

    local function call(p23, ...) -- Line: 87
        -- upvalues: u18 (copy), u1 (ref)
        local v24 = u18 and u18.Gameplay;

        if type(v24) ~= "table" then
            v24 = nil;
        end;

        if not v24 or type(v24[p23]) ~= "function" then
            return false, u1.NO_PREVIEW;
        end;

        local v25, v26, v27, v28 = pcall(v24[p23], v24, ...);

        if v25 then
            return v26 ~= false, v27, v28;
        end;

        warn("[JBS UI] Gameplay." .. p23 .. " failed: " .. tostring(v26));

        return false, u1.NO_PREVIEW;
    end;

    local function picked() -- Line: 99
        -- upvalues: u20 (copy)
        local success, result = pcall(u20.Song);

        if success and type(result) == "string" then
            return result;
        end;

        return nil;
    end;

    local function setFill(p29) -- Line: 103
        -- upvalues: u21 (copy), Frame2 (copy)
        u21.Fill = p29;
        Frame2.Size = UDim2.fromScale(p29, 1);
    end;

    local function show() -- Line: 108
        -- upvalues: Kit (copy), u19 (copy), u1 (ref), u21 (copy), u20 (copy), Frame (copy), Frame2 (copy)
        Kit.setButtonText(u19, u1.Label(u21.State));
        local setEnabled = Kit.setEnabled;
        local v30;

        if u21.State == "Playing" or u21.State == "Loading" then
            v30 = true;
        else
            local success, result = pcall(u20.Song);

            if not success or type(result) ~= "string" then
                result = nil;
            end;

            v30 = result ~= nil;
        end;

        setEnabled(u19, v30);
        Frame.Visible = u21.State == "Playing";

        if u21.State ~= "Playing" then
            u21.Fill = 0;
            Frame2.Size = UDim2.fromScale(0, 1);
        end;

        u19:SetAttribute("PreviewState", u21.State);
    end;

    local function setState(p31, p32) -- Line: 118
        -- upvalues: u21 (copy), show (copy)
        u21.State = p31;

        if p32 ~= nil or p31 == "Idle" then
            u21.SongId = p32;
        end;

        show();
    end;

    function u21.Step() -- Line: 128
        -- upvalues: u21 (copy), u18 (copy), u1 (ref), show (copy), Frame2 (copy)
        if u21.State ~= "Playing" then
            return false;
        end;

        local v33 = u18 and u18.Gameplay;

        if type(v33) ~= "table" then
            v33 = nil;
        end;

        if v33 then
            v33 = v33.Local;
        end;

        if u1.IsPlaying(v33, u21.SongId) then
            local v34 = u1.Progress(workspace:GetServerTimeNow(), v33.Start or u21.Start, v33.Stop);
            u21.Fill = v34;
            Frame2.Size = UDim2.fromScale(v34, 1);

            return true;
        end;

        u21.State = "Idle";
        u21.SongId = nil;
        show();

        return false;
    end;

    local function follow(u35) -- Line: 141
        -- upvalues: u21 (copy)
        task.spawn(function() -- Line: 142
            -- upvalues: u21 (ref), u35 (copy)
            while u21.Token == u35 and u21.Step() do
                task.wait(0.05);
            end;
        end);
    end;

    function u21.Begin(p36) -- Line: 150
        -- upvalues: u21 (copy), u1 (ref), call (copy), show (copy), u18 (copy), u17 (copy)
        local v37 = u21;
        v37.Token = v37.Token + 1;
        local Token = u21.Token;

        for i = 1, u1.Tries() do
            u21.Start = workspace:GetServerTimeNow();
            local v38, v39, v40 = call("PreviewSong", p36, {
                Hush = true
            });

            if u21.Token ~= Token then
                return;
            end;

            if v38 then
                u21.State = "Playing";

                if p36 ~= nil then
                    u21.SongId = p36;
                end;

                show();
                task.spawn(function() -- Line: 142
                    -- upvalues: u21 (ref), Token (copy)
                    while u21.Token == Token and u21.Step() do
                        task.wait(0.05);
                    end;
                end);

                return;
            end;

            if not u1.IsLoading(v39, v40) then
                local v41 = u18 and u18.Gameplay;

                if type(v41) ~= "table" then
                    v41 = nil;
                end;

                if v41 and (type(v41.Local) == "table" and (v41.Local.Kind == "Preview" and (v41.Local.Hush and v41.Local.SongId == u21.SongId))) then
                    call("StopPreview");
                end;

                u21.State = "Idle";
                u21.SongId = nil;
                show();
                local Toast = u17.Toast;

                if type(v39) ~= "string" or v39 == "" then
                    v39 = u1.NO_PREVIEW;
                end;

                Toast(v39, "Info");

                return;
            end;

            u21.State = "Loading";

            if p36 ~= nil then
                u21.SongId = p36;
            end;

            show();
            task.wait(u1.RETRY_EVERY);

            if u21.Token ~= Token then
                return;
            end;

            local _ = i;
        end;

        u21.State = "Retry";

        if p36 ~= nil then
            u21.SongId = p36;
        end;

        show();
    end;

    function u21.Stop() -- Line: 184
        -- upvalues: u21 (copy), u18 (copy), u1 (ref), call (copy), show (copy)
        local State = u21.State;
        local SongId = u21.SongId;
        local v42 = u21;
        v42.Token = v42.Token + 1;

        if State == "Playing" then
            local v43 = u18 and u18.Gameplay;

            if type(v43) ~= "table" then
                v43 = nil;
            end;

            if v43 and u1.IsPlaying(v43.Local, SongId) then
                call("StopPreview");
            end;
        end;

        u21.State = "Idle";
        u21.SongId = nil;
        show();
    end;

    function u21.Toggle() -- Line: 196
        -- upvalues: u20 (copy), u1 (ref), u21 (copy)
        local success, result = pcall(u20.Song);

        if not success or type(result) ~= "string" then
            result = nil;
        end;

        local v44 = u1.PressAction(u21.State, result);

        if v44 == "Stop" then
            u21.Stop();

            return;
        end;

        if v44 == "Start" then
            u21.Begin(result);
        end;
    end;

    function u21.Refresh() -- Line: 207
        -- upvalues: u20 (copy), u21 (copy), u1 (ref), show (copy)
        local success, result = pcall(u20.Song);

        if not success or type(result) ~= "string" then
            result = nil;
        end;

        if not (u21.State ~= "Playing" and u21.State ~= "Loading" or (result == nil or result == u21.SongId)) then
            u1.Spawn(u21.Begin, result);

            return;
        end;

        if u21.State == "Retry" and result ~= u21.SongId then
            u21.State = "Idle";
        end;

        show();
    end;

    function u21.Playing() -- Line: 219
        -- upvalues: u21 (copy)
        if u21.State == "Playing" then
            return u21.SongId;
        end;

        return nil;
    end;

    u19.Activated:Connect(function() -- Line: 223
        -- upvalues: u19 (copy), u21 (copy)
        if u19:GetAttribute("Disabled") == true then
            return;
        end;

        u21.Toggle();
    end);
    show();

    return u21;
end;

return u1;