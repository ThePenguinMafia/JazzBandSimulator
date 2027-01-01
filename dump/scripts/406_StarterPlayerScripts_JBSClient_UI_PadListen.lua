-- Decompiled with Potassium's decompiler.

local u1 = {
    ACTION = "JBS_PadCapture",
    WAIT = 8,
    HELD_MAX = 1.5,
    AFTER = 0.05,
    OPENING = 0.2
};
local u2 = { "ButtonSelect", "Thumbstick1", "Thumbstick2" };

function u1.Kind(p3, p4) -- Line: 30
    return p3 == "ButtonSelect" and "Cancel" or (p4 and p4[p3] and "Take" or (p3 ~= "ButtonStart" and (string.match(p3, "^Button") or string.match(p3, "^DPad")) and "Other" or nil));
end;

function u1.Place(p5, p6, p7) -- Line: 42
    local table_clone_ret = table.clone(p5);
    local table_find_ret = table.find(table_clone_ret, p7);

    if table_find_ret == p6 then
        table_find_ret = nil;
    end;

    if table_find_ret then
        table_clone_ret[table_find_ret] = table_clone_ret[p6];
    end;

    table_clone_ret[p6] = p7;

    return table_clone_ret, table_find_ret;
end;

function u1.PlaceOctave(p8, p9, p10, p11) -- Line: 57
    -- upvalues: u1 (copy)
    if table.find(p9, p11) then
        return nil;
    end;

    local v12 = {};
    local v13 = p8[1];

    if not v13 or table.find(p9, v13) then
        v13 = false;
    end;

    v12[1] = v13;
    local v14 = p8[2];

    if not v14 or table.find(p9, v14) then
        v14 = false;
    end;

    v12[2] = v14;

    for i = 1, 2 do
        local v15;

        if v12[i] then
            v15 = i;
        else
            v15 = i;

            for _, v in { "ButtonR3", "ButtonL3", "ButtonR1", "ButtonL1", "DPadUp", "DPadDown" } do
                if v ~= p11 and not (table.find(p9, v) or (v12[1] == v or v12[2] == v)) then
                    v12[v15] = v;
                    break;
                end;
            end;
        end;
    end;

    return u1.Place({ v12[1] or "ButtonR3", v12[2] or "ButtonL3" }, p10, p11);
end;

function u1.KeyboardRows(p16, p17) -- Line: 81
    return p16 == true and true or p17 ~= true;
end;

local u18 = nil;

local function real() -- Line: 88
    return {
        Gui = game:GetService("GuiService"),
        UIS = game:GetService("UserInputService"),
        CAS = game:GetService("ContextActionService"),
        Clock = os.clock,
        Delay = task.delay,
        Defer = task.defer,

        Code = function(p19) -- Line: 92, Name: Code
            return Enum.KeyCode[p19];
        end,

        Priority = Enum.ContextActionPriority.High.Value + 200,
        Sink = Enum.ContextActionResult.Sink
    };
end;

function u1.Start(u20, p21) -- Line: 107
    -- upvalues: u18 (ref), real (copy), u1 (copy), u2 (copy)
    if u18 then
        u18.Stop();
    end;

    local u22 = p21 or real();
    local Gui = u22.Gui;
    local UIS = u22.UIS;
    local CAS = u22.CAS;
    local u23 = {
        Live = true,
        Taken = nil,
        Pad = false
    };
    local u24 = u22.Clock();
    local SelectedObject = Gui.SelectedObject;
    local GuiNavigationEnabled = Gui.GuiNavigationEnabled;
    local AutoSelectGuiEnabled = Gui.AutoSelectGuiEnabled;
    local u25 = {};

    local function free(p26) -- Line: 119
        -- upvalues: u23 (copy), u18 (ref), Gui (copy), GuiNavigationEnabled (copy), AutoSelectGuiEnabled (copy), u25 (copy), CAS (copy), u1 (ref), u20 (copy), SelectedObject (copy)
        if not u23.Live then
            return;
        end;

        u23.Live = false;

        if u18 == u23 then
            u18 = nil;
        end;

        Gui.GuiNavigationEnabled = GuiNavigationEnabled;
        Gui.AutoSelectGuiEnabled = AutoSelectGuiEnabled;

        for _, v in u25 do
            v:Disconnect();
        end;

        CAS:UnbindAction(u1.ACTION);
        local Home = u20.Home;

        if p26 and (SelectedObject ~= nil or u23.Pad) and (Home and (u20.CanSelect == nil or u20.CanSelect())) then
            Gui.SelectedObject = Home;
        end;

        if u20.OnFree then
            u20.OnFree();
        end;
    end;

    function u23.Stop() -- Line: 141
        -- upvalues: free (copy)
        free(true);
    end;

    function u23.Take(p27) -- Line: 145
        -- upvalues: u23 (copy), u22 (ref), u1 (ref)
        if u23.Live and not u23.Taken then
            u23.Taken = p27;
            u22.Delay(u1.HELD_MAX, u23.Stop);
        end;
    end;

    local function cancel(p28, p29) -- Line: 151
        -- upvalues: u23 (copy), free (copy), u20 (copy)
        if not u23.Live then
            return;
        end;

        local v30 = u23.Taken ~= nil;
        free(p29);

        if not v30 and u20.OnCancel then
            u20.OnCancel(p28);
        end;
    end;

    local function down(u31) -- Line: 163
        -- upvalues: u23 (copy), u22 (ref), u24 (copy), u1 (ref), u20 (copy)
        if not u23.Live or (u23.Taken or u31 == "ButtonA" and u22.Clock() - u24 < u1.OPENING) then
            return;
        end;

        local u32 = u1.Kind(u31, u20.Buttons);

        if not u32 then
            return;
        end;

        u23.Pad = true;
        u23.Take(u31);
        u22.Defer(function() -- Line: 173
            -- upvalues: u32 (copy), u20 (ref), u31 (copy)
            if u32 == "Take" then
                u20.OnButton(u31);

                return;
            end;

            if u32 == "Other" and u20.OnOther then
                u20.OnOther(u31);

                return;
            end;

            if u20.OnCancel then
                u20.OnCancel("Button");
            end;
        end);
    end;

    local function up(p33) -- Line: 183
        -- upvalues: u23 (copy), u22 (ref), u1 (ref)
        if u23.Live and u23.Taken == p33 then
            u22.Delay(u1.AFTER, u23.Stop);
        end;
    end;

    Gui.GuiNavigationEnabled = false;
    Gui.AutoSelectGuiEnabled = false;
    Gui.SelectedObject = nil;
    local v34 = {};

    for _, v in u2 do
        table.insert(v34, u22.Code(v));
    end;

    for i in u20.All or u20.Buttons do
        table.insert(v34, u22.Code(i));
    end;

    CAS:BindActionAtPriority(u1.ACTION, function(p35, p36, p37) -- Line: 198
        -- upvalues: down (copy), u23 (copy), u22 (ref), u1 (ref)
        if p36.Name == "Begin" then
            down(p37.KeyCode.Name);
        elseif (p36.Name == "End" or p36.Name == "Cancel") and (u23.Live and p37.KeyCode.Name == u23.Taken) then
            u22.Delay(u1.AFTER, u23.Stop);
        end;

        return u22.Sink;
    end, false, u22.Priority, table.unpack(v34));

    local function isPad(p38) -- Line: 207
        return string.match(p38.UserInputType.Name, "^Gamepad") ~= nil;
    end;

    table.insert(u25, UIS.InputBegan:Connect(function(p39) -- Line: 210
        -- upvalues: down (copy), u23 (copy), free (copy), u20 (copy)
        if string.match(p39.UserInputType.Name, "^Gamepad") ~= nil then
            down(p39.KeyCode.Name);

            return;
        end;

        if p39.KeyCode.Name == "Escape" then
            if not u23.Live then
                return;
            end;

            local v40 = u23.Taken ~= nil;
            free(true);

            if not v40 and u20.OnCancel then
                u20.OnCancel("Escape");
            end;
        end;
    end));
    table.insert(u25, UIS.InputEnded:Connect(function(p41) -- Line: 217
        -- upvalues: u23 (copy), u22 (ref), u1 (ref)
        if u23.Live and p41.KeyCode.Name == u23.Taken then
            u22.Delay(u1.AFTER, u23.Stop);
        end;
    end));
    table.insert(u25, UIS.GamepadDisconnected:Connect(function() -- Line: 220
        -- upvalues: u23 (copy), free (copy), u20 (copy)
        if not u23.Live then
            return;
        end;

        local v42 = u23.Taken ~= nil;
        free(true);

        if not v42 and u20.OnCancel then
            u20.OnCancel("Unplugged");
        end;
    end));
    table.insert(u25, Gui.MenuOpened:Connect(function() -- Line: 223
        -- upvalues: u23 (copy), free (copy), u20 (copy)
        if not u23.Live then
            return;
        end;

        local v43 = u23.Taken ~= nil;
        free(true);

        if not v43 and u20.OnCancel then
            u20.OnCancel("Menu");
        end;
    end));
    local PropertyChangedSignal = Gui:GetPropertyChangedSignal("SelectedObject");
    table.insert(u25, PropertyChangedSignal:Connect(function() -- Line: 227
        -- upvalues: u23 (copy), Gui (copy), u18 (ref), GuiNavigationEnabled (copy), AutoSelectGuiEnabled (copy), u25 (copy), CAS (copy), u1 (ref), u20 (copy)
        if u23.Live and Gui.SelectedObject ~= nil then
            if not u23.Live then
                return;
            end;

            local v44 = u23.Taken ~= nil;

            if u23.Live then
                u23.Live = false;

                if u18 == u23 then
                    u18 = nil;
                end;

                Gui.GuiNavigationEnabled = GuiNavigationEnabled;
                Gui.AutoSelectGuiEnabled = AutoSelectGuiEnabled;

                for _, v in u25 do
                    v:Disconnect();
                end;

                CAS:UnbindAction(u1.ACTION);
                local _ = u20.Home;

                if u20.OnFree then
                    u20.OnFree();
                end;
            end;

            if not v44 and u20.OnCancel then
                u20.OnCancel("Other");
            end;
        end;
    end));
    u22.Delay(u1.WAIT, function() -- Line: 232
        -- upvalues: u23 (copy), free (copy), u20 (copy)
        if not u23.Taken then
            if not u23.Live then
                return;
            end;

            local v45 = u23.Taken ~= nil;
            free(true);

            if not v45 and u20.OnCancel then
                u20.OnCancel("Time");
            end;
        end;
    end);
    u18 = u23;

    return u23;
end;

function u1.Busy() -- Line: 242
    -- upvalues: u18 (ref)
    return u18 ~= nil;
end;

return u1;