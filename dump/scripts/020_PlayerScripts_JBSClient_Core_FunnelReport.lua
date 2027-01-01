-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local ScriptContext = game:GetService("ScriptContext");
local u1 = {
    Devices = { "PC", "Phone", "Tablet", "Console", "VR" },
    Steps = { "Ready", "Input", "PopupFavoriteFavorited", "PopupFavoriteDeclined", "PopupFavoriteNoAnswer", "PopupBundleBuyPressed", "PopupBundleNotNow", "PopupBundleClosed", "ReturnJoinShown", "ReturnJoinDone", "ReturnJoinDismissed", "ReturnJoinIgnored" },
    ShopFrom = { "Dock", "Plus", "Wardrobe", "Profile", "Tomato", "Popup", "Jukebox", "Other" }
};

local function setOf(p2) -- Line: 43
    local v3 = {};

    for _, v in p2 do
        v3[v] = true;
    end;

    return v3;
end;

local u4 = {};
local u5 = { 15, 20, 30, 45 };

for _, v in u1.Steps do
    u4[v] = true;
end;

local u6 = {};

for _, v in u1.ShopFrom do
    u6[v] = true;
end;

function u1.ClassOf(p7) -- Line: 56
    if type(p7) ~= "table" then
        return "PC";
    end;

    if p7.VR == true then
        return "VR";
    end;

    if p7.TenFoot == true then
        return "Console";
    end;

    if p7.Touch ~= true or (p7.Keyboard == true or p7.Mouse == true) then
        return "PC";
    end;

    local v8 = tonumber(p7.ShortSide) or 0;

    return v8 == v8 and v8 >= 600 and "Tablet" or "Phone";
end;

function u1.ShopFromOf(p9) -- Line: 74
    -- upvalues: u6 (copy)
    if type(p9) == "string" and u6[p9] then
        return p9;
    end;

    return nil;
end;

function u1.NewSteps() -- Line: 80
    -- upvalues: u4 (copy)
    local u10 = {
        List = {},
        Seen = {}
    };

    function u10.Add(p11) -- Line: 82
        -- upvalues: u4 (ref), u10 (copy)
        if type(p11) ~= "string" or (not u4[p11] or u10.Seen[p11]) then
            return false;
        end;

        u10.Seen[p11] = true;
        table.insert(u10.List, p11);

        return true;
    end;

    function u10.Peek() -- Line: 90
        -- upvalues: u10 (copy)
        return u10.List[1];
    end;

    function u10.Drop() -- Line: 93
        -- upvalues: u10 (copy)
        table.remove(u10.List, 1);
    end;

    return u10;
end;

function u1.FavoriteStep(p12) -- Line: 102
    if typeof(p12) == "EnumItem" then
        p12 = p12.Name;
    end;

    return p12 == "Success" and "PopupFavoriteFavorited" or (p12 == "PermissionDenied" and "PopupFavoriteDeclined" or "PopupFavoriteNoAnswer");
end;

local u13 = {
    BuyPressed = "PopupBundleBuyPressed",
    NotNow = "PopupBundleNotNow",
    Closed = "PopupBundleClosed"
};

function u1.BundleStep(p14) -- Line: 115
    -- upvalues: u13 (copy)
    return u13[p14] or "PopupBundleClosed";
end;

local u15 = {
    Shown = "ReturnJoinShown",
    Done = "ReturnJoinDone",
    Dismissed = "ReturnJoinDismissed",
    Ignored = "ReturnJoinIgnored"
};

function u1.ReturnJoinStep(p16) -- Line: 121
    -- upvalues: u15 (copy)
    if type(p16) == "string" then
        return u15[p16];
    end;

    return nil;
end;

function u1.NewAnswer(u17) -- Line: 128
    local u18 = {
        Step = nil,
        Taken = false,
        Sent = false
    };

    local function flush() -- Line: 130
        -- upvalues: u18 (copy), u17 (copy)
        if u18.Taken and (u18.Step ~= nil and not u18.Sent) then
            u18.Sent = true;
            u17(u18.Step);
        end;
    end;

    function u18.Answer(p19) -- Line: 136
        -- upvalues: u18 (copy), u17 (copy)
        if type(p19) == "string" and u18.Step == nil then
            u18.Step = p19;

            if u18.Taken and (u18.Step ~= nil and not u18.Sent) then
                u18.Sent = true;
                u17(u18.Step);
            end;
        end;
    end;

    function u18.ShownTaken() -- Line: 142
        -- upvalues: u18 (copy), u17 (copy)
        u18.Taken = true;

        if u18.Taken and (u18.Step ~= nil and not u18.Sent) then
            u18.Sent = true;
            u17(u18.Step);
        end;
    end;

    return u18;
end;

local u20 = u1.NewSteps();
u20.Add("Ready");
local u21 = nil;
local u22 = (-1 / 0);

function u1.Step(p23) -- Line: 156
    -- upvalues: u20 (copy)
    return u20.Add(p23);
end;

function u1.SetShopFrom(p24) -- Line: 162
    -- upvalues: u21 (ref), u1 (copy), u22 (ref)
    u21 = u1.ShopFromOf(p24);
    u22 = os.clock();
end;

function u1.DeviceClass() -- Line: 168
    -- upvalues: GuiService (copy), u1 (copy), UserInputService (copy)
    local success, result = pcall(function() -- Line: 169
        return game:GetService("VRService").VREnabled;
    end);
    local success2, result2 = pcall(function() -- Line: 172
        -- upvalues: GuiService (ref)
        return GuiService:IsTenFootInterface();
    end);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v25;

    if workspace_CurrentCamera then
        v25 = workspace_CurrentCamera.ViewportSize;
    else
        v25 = Vector2.zero;
    end;

    local ClassOf = u1.ClassOf;
    local v26 = {};

    if success then
        success = result == true;
    end;

    v26.VR = success;

    if success2 then
        success2 = result2 == true;
    end;

    v26.TenFoot = success2;
    v26.Touch = UserInputService.TouchEnabled;
    v26.Keyboard = UserInputService.KeyboardEnabled;
    v26.Mouse = UserInputService.MouseEnabled;
    v26.ShortSide = math.min(v25.X, v25.Y);

    return ClassOf(v26);
end;

local function fpsBand(p27) -- Line: 181
    -- upvalues: u5 (copy)
    local v28 = 0;

    for i, v in u5 do
        if v <= p27 then
            v28 = i;
        end;
    end;

    return v28;
end;

local function hookShopFrom(p29) -- Line: 194
    -- upvalues: u1 (copy)
    if type(p29) ~= "table" or p29.JBS_ShopFromHooked then
        return;
    end;

    p29.JBS_ShopFromHooked = true;

    for _, v in { "Open", "Toggle" } do
        local u30 = p29[v];

        if type(u30) == "function" then
            p29[v] = function(p31, p32, ...) -- Line: 202
                -- upvalues: u1 (ref), u30 (copy)
                if p31 == "Shop" then
                    local SetShopFrom = u1.SetShopFrom;
                    local v33;

                    if type(p32) == "table" then
                        v33 = p32.From;
                    else
                        v33 = nil;
                    end;

                    pcall(SetShopFrom, v33);
                end;

                return u30(p31, p32, ...);
            end;
        end;
    end;
end;

function u1.Start(u34, p35) -- Line: 212
    -- upvalues: hookShopFrom (copy), UserInputService (copy), u20 (copy), ScriptContext (copy), RunService (copy), u1 (copy), u21 (ref), u5 (copy), u22 (ref)
    local Actions = p35.Actions;
    local u36 = nil;
    local u37 = (-1 / 0);
    local u38 = nil;
    local u39 = nil;
    local u40 = nil;
    local u41 = (-1 / 0);
    local u42 = false;
    local u43 = {};
    local success, result = pcall(hookShopFrom, u34);

    if not success then
        warn("[JBS] funnel report: shop from: " .. tostring(result));
    end;

    UserInputService.InputBegan:Connect(function(p44) -- Line: 224
        -- upvalues: u42 (ref), u20 (ref)
        local UserInputType = p44.UserInputType;

        if u42 then
            return;
        end;

        if UserInputType == Enum.UserInputType.Keyboard or (UserInputType == Enum.UserInputType.Touch or (UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.MouseButton2 or string.sub(UserInputType.Name, 1, 7) == "Gamepad"))) then
            u42 = true;
            u20.Add("Input");
        end;
    end);
    ScriptContext.Error:Connect(function() -- Line: 235
        -- upvalues: u40 (ref), u41 (ref)
        if not u40 and os.clock() - u41 >= 60 then
            u40 = os.clock();
        end;
    end);
    local u45 = 0;
    local os_clock_ret = os.clock();
    RunService.Heartbeat:Connect(function() -- Line: 243
        -- upvalues: u45 (ref), os_clock_ret (ref), u38 (ref)
        u45 = u45 + 1;
        local os_clock_ret2 = os.clock();

        if os_clock_ret2 - os_clock_ret >= 10 then
            u38 = math.floor(u45 / (os_clock_ret2 - os_clock_ret) + 0.5);
            u45 = 0;
            os_clock_ret = os_clock_ret2;
        end;
    end);

    local function topName() -- Line: 252
        -- upvalues: u34 (copy)
        local v46 = u34 and u34.Stack and u34.Stack[#u34.Stack];

        return v46 and v46.Name or "";
    end;

    local function current() -- Line: 256
        -- upvalues: u34 (copy), u1 (ref), u21 (ref), u38 (ref), u39 (ref), u5 (ref)
        local v47 = u34 and u34.Stack and u34.Stack[#u34.Stack];
        local v48 = v47 and v47.Name or "";
        local v49 = {
            kind = "Funnel",
            window = v48,
            device = u1.DeviceClass()
        };

        if v48 == "Shop" then
            local v50 = u34.Windows and u34.Windows.Shop;

            if v50 then
                v50 = v50.Tab;
            end;

            v49.tab = v50;
            v49.from = u21;
        elseif v48 == "Encore" then
            local u51 = u34.Screens and u34.Screens.Encore;
            local success2, result2 = pcall(function() -- Line: 265
                -- upvalues: u51 (copy)
                local v52 = u51 and u51.DevState and u51.DevState();

                return v52;
            end);

            if success2 and type(result2) == "table" then
                local Step = result2.Step;
                local v53 = result2.Target ~= nil;
                local v54 = result2.Instrument ~= nil;
                v49.ek = result2.Kind;
                v49.es = Step;
                v49.et = v53;
                v49.ei = v54;
            end;
        end;

        if u38 then
            if u39 == nil then
                v49.fps = u38;
            else
                local v55 = u38;
                local v56 = 0;

                for i, v in u5 do
                    if v <= v55 then
                        v56 = i;
                    end;
                end;

                local v57 = u39;
                local v58 = 0;

                for i, v in u5 do
                    if v <= v57 then
                        v58 = i;
                    end;
                end;

                if v56 ~= v58 then
                    v49.fps = u38;
                end;
            end;
        end;

        return v49;
    end;

    local function keyOf(p59) -- Line: 277
        return table.concat({
            p59.window,
            tostring(p59.tab),
            tostring(p59.ek),
            tostring(p59.es),
            tostring(p59.et),
            tostring(p59.ei),
            p59.device,
            (tostring(p59.from))
        }, "|");
    end;

    local function turn() -- Line: 281
        -- upvalues: u21 (ref), u22 (ref), u34 (copy), u37 (ref), current (copy), keyOf (copy), u20 (ref), u40 (ref), u36 (ref), Actions (copy), u43 (copy), u41 (ref), u39 (ref)
        if u21 ~= nil and os.clock() - u22 > 2 then
            local v60 = u34 and u34.Stack and u34.Stack[#u34.Stack];

            if (v60 and v60.Name or "") ~= "Shop" then
                u21 = nil;
            end;
        end;

        if os.clock() - u37 >= 1.5 then
            local v61 = current();
            local v62 = keyOf(v61);
            local v63 = u20.Peek();

            if v63 then
                v61.step = v63;
            end;

            if u40 then
                v61.err = true;
            end;

            if v63 or (v61.err or (v61.fps or (v62 ~= u36 or os.clock() - u37 >= 30))) then
                u37 = os.clock();
                local v64 = Actions.Call("Report", v61);

                if v64 and (v64.ok and (type(v64.data) == "table" and v64.data.F == true)) then
                    u36 = v62;

                    if v63 then
                        u20.Drop();
                        table.insert(u43, v63);
                    end;

                    if v61.err then
                        local os_clock_ret2 = os.clock();
                        u40 = nil;
                        u41 = os_clock_ret2;
                    end;

                    if v61.fps then
                        u39 = v61.fps;
                    end;
                end;
            end;
        end;
    end;

    task.spawn(function() -- Line: 318
        -- upvalues: turn (copy)
        local v65 = (-1 / 0);

        while true do
            local v66, v67;

            repeat
                task.wait(0.5);
                v66, v67 = pcall(turn);
            until not v66 and os.clock() - v65 >= 60;

            v65 = os.clock();
            warn("[JBS] funnel report: " .. tostring(v67));
        end;
    end);

    function u1.DevState() -- Line: 333
        -- upvalues: u20 (ref), u43 (copy), u21 (ref), u1 (ref), u34 (copy)
        local v68 = {};

        for i in u20.Seen do
            table.insert(v68, i);
        end;

        table.sort(v68);
        local v69 = {
            Waiting = table.clone(u20.List),
            Queued = v68,
            Taken = table.clone(u43),
            ShopFrom = u21,
            Device = u1.DeviceClass()
        };
        local v70 = u34 and u34.Stack and u34.Stack[#u34.Stack];
        v69.Window = v70 and v70.Name or "";

        return v69;
    end;

    if RunService:IsStudio() and (type(u34) == "table" and (type(u34.Screens) == "table" and u34.Screens.FunnelReport == nil)) then
        u34.Screens.FunnelReport = u1;
    end;
end;

return u1;