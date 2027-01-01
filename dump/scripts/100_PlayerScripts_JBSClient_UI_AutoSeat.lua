-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Chairs = require(Shared.Chairs);
local ArrivalHold = require(Shared.ArrivalHold);
local u1 = {
    Done = false,
    SeatedAt = nil
};

function u1.Start(u2, u3) -- Line: 38
    -- upvalues: ArrivalHold (copy), u1 (copy), Chairs (copy)
    local State = u3.State;
    local u4 = ArrivalHold.new(os.clock());
    local u5 = {};
    local u6 = {};

    local function look() -- Line: 45
        -- upvalues: ArrivalHold (ref), u4 (copy), State (copy)
        return ArrivalHold.Step(u4, {
            Known = State.Current ~= nil,
            Phase = State.Phase(),
            Voted = State.MyVote() ~= nil
        }, os.clock());
    end;

    local function busy() -- Line: 48
        -- upvalues: u2 (copy)
        local Toasts = u2.Screens.Toasts;
        local success, result = pcall(function() -- Line: 50
            -- upvalues: Toasts (copy)
            return not (Toasts and Toasts.Busy) and 0 or Toasts.Busy();
        end);

        return not success and 0 or result;
    end;

    function u1.Later(p7, p8) -- Line: 59
        -- upvalues: ArrivalHold (ref), look (copy), u4 (copy), u5 (copy)
        if not ArrivalHold.Kinds[p7] or type(p8) ~= "function" then
            return false;
        end;

        look();

        if not ArrivalHold.Holding(u4) and next(u5) == nil then
            return false;
        end;

        u5[p7] = p8;

        return true;
    end;

    function u1.Holding() -- Line: 70
        -- upvalues: ArrivalHold (ref), u4 (copy)
        return ArrivalHold.Holding(u4);
    end;

    task.spawn(function() -- Line: 73
        -- upvalues: look (copy), u5 (copy), ArrivalHold (ref), u4 (copy), u2 (copy), State (copy), u6 (copy)
        while true do
            local v9 = look();
            local v10;

            if next(u5) == nil then
                v10 = nil;
            else
                local Pick = ArrivalHold.Pick;
                local os_clock_ret = os.clock();
                local Toasts = u2.Screens.Toasts;
                local success, result = pcall(function() -- Line: 50
                    -- upvalues: Toasts (copy)
                    return not (Toasts and Toasts.Busy) and 0 or Toasts.Busy();
                end);
                v10 = Pick(u4, u5, os_clock_ret, not success and 0 or result);
            end;

            if v10 then
                local v11 = u5[v10];
                u5[v10] = nil;
                local v12, v13;

                if v10 == "Loading" or ArrivalHold.Keep(v10, {
                    InBand = ArrivalHold.InBand(State.MyState())
                }) then
                    v12, v13 = pcall(v11);
                else
                    v12 = true;
                    v13 = false;
                end;

                if not v12 then
                    warn("[JBS UI] arrival: " .. v10 .. " failed: " .. tostring(v13));
                end;

                if v12 then
                    v12 = v13 == true;
                end;

                if v12 then
                    ArrivalHold.Shown(u4, os.clock());
                end;

                local v14 = {
                    Kind = v10,
                    Shown = v12
                };
                local os_clock_ret = os.clock();
                local v15 = u4.EndedAt or os.clock();
                v14.After = math.floor((os_clock_ret - v15) * 10 + 0.5) / 10;
                v14.Phase = State.Phase();
                table.insert(u6, v14);
            else
                if v9 == "Done" and next(u5) == nil then
                    return;
                end;

                task.wait(0.1);
            end;
        end;
    end);

    function u1.DevState() -- Line: 100
        -- upvalues: ArrivalHold (ref), u5 (copy), u4 (copy), u6 (copy), u2 (copy), u1 (ref), State (copy)
        local v16 = {};

        for _, v in ArrivalHold.Order do
            if u5[v] then
                table.insert(v16, v);
            end;
        end;

        local v17 = {
            Mode = u4.Mode,
            Why = u4.Why,
            Holding = ArrivalHold.Holding(u4),
            Held = u4.Held,
            Waiting = table.concat(v16, ","),
            Out = u6
        };
        local Toasts = u2.Screens.Toasts;
        local success, result = pcall(function() -- Line: 50
            -- upvalues: Toasts (copy)
            return not (Toasts and Toasts.Busy) and 0 or Toasts.Busy();
        end);
        v17.Busy = not success and 0 or result;
        v17.Done = u1.Done;
        v17.Seated = u1.SeatedAt ~= nil;
        v17.Phase = State.Phase();
        v17.Voted = State.MyVote() ~= nil;

        return v17;
    end;

    local function soundsIn() -- Line: 113
        -- upvalues: State (copy), u3 (copy)
        local v18 = State.Current and State.Current.Session;
        local u19 = type(v18) == "table" and v18.SongId or nil;
        local success, result = pcall(function() -- Line: 116
            -- upvalues: u3 (ref), u19 (copy)
            return u3.Audio:IsReady(u19);
        end);

        return not success or result == true;
    end;

    local function songOn() -- Line: 121
        -- upvalues: State (copy)
        local v20 = State.Phase();

        return v20 == "Prepare" and true or v20 == "Performing";
    end;

    local function seated(u21) -- Line: 125
        -- upvalues: u1 (ref), Chairs (ref), ArrivalHold (ref), State (copy), u2 (copy)
        u1.SeatedAt = os.clock();
        local u22 = Chairs.ById[u21.Chair];

        local function toast(p23) -- Line: 129
            -- upvalues: ArrivalHold (ref), u22 (copy), State (ref), u21 (copy), u2 (ref)
            local v24 = ArrivalHold.SeatText(u22 and u22.Short, State.Phase(), State.MyVote() ~= nil, u21.FromT ~= nil, p23);

            if not v24 then
                return false;
            end;

            u2.Toast(v24, "Success");

            return true;
        end;

        if not u1.Later("Seat", function() -- Line: 137
            -- upvalues: ArrivalHold (ref), u22 (copy), State (ref), u21 (copy), u2 (ref)
            local v25 = ArrivalHold.SeatText(u22 and u22.Short, State.Phase(), State.MyVote() ~= nil, u21.FromT ~= nil, true);

            if not v25 then
                return false;
            end;

            u2.Toast(v25, "Success");

            return true;
        end) then
            if u22 then
                u22 = u22.Short;
            end;

            local v26 = ArrivalHold.SeatText(u22, State.Phase(), State.MyVote() ~= nil, u21.FromT ~= nil, false);

            if not v26 then
                return;
            end;

            u2.Toast(v26, "Success");
        end;
    end;

    local function ask() -- Line: 143
        -- upvalues: u3 (copy), State (copy)
        local Call = u3.Actions.Call;
        local v27 = {};
        local v28 = State.Phase();
        local v29;

        if v28 == "Prepare" and true or v28 == "Performing" then
            local v30 = State.Current and State.Current.Session;
            local u31;

            if type(v30) == "table" then
                u31 = v30.SongId or nil;
            else
                u31 = nil;
            end;

            local success, result = pcall(function() -- Line: 116
                -- upvalues: u3 (ref), u31 (copy)
                return u3.Audio:IsReady(u31);
            end);
            v29 = success and result ~= true and true or false or nil;
        else
            v29 = nil;
        end;

        v27.tuning = v29;

        return Call("AutoSeat", v27);
    end;

    local function chairOpen() -- Line: 147
        -- upvalues: State (copy), Chairs (ref)
        local u32 = State.Current and State.Current.Band;
        local u33;

        if u32 then
            u33 = u32.Roster;
        else
            u33 = u32;
        end;

        if u32 then
            u32 = u32.Next;
        end;

        local v34;

        if type(u33) == "table" then
            v34 = Chairs.NextOpen(function(p35) -- Line: 150
                -- upvalues: u33 (copy), u32 (copy)
                local v36;

                if u33[p35] == nil then
                    v36 = type(u32) ~= "table" and true or u32[p35] == nil;
                else
                    v36 = false;
                end;

                return v36;
            end) ~= nil;
        else
            v34 = false;
        end;

        return v34;
    end;

    local function waitForChair() -- Line: 155
        -- upvalues: State (copy), Chairs (ref), u1 (ref), u2 (copy), u3 (copy), seated (copy)
        local v37 = false;

        while true do
            local v38 = State.MyState();

            if v38 ~= "Audience" and v38 ~= "Practice" then
                break;
            end;

            local u39 = State.Current and State.Current.Band;
            local u40;

            if u39 then
                u40 = u39.Roster;
            else
                u40 = u39;
            end;

            if u39 then
                u39 = u39.Next;
            end;

            local v41;

            if type(u40) == "table" then
                v41 = Chairs.NextOpen(function(p42) -- Line: 150
                    -- upvalues: u40 (copy), u39 (copy)
                    local v43;

                    if u40[p42] == nil then
                        v43 = type(u39) ~= "table" and true or u39[p42] == nil;
                    else
                        v43 = false;
                    end;

                    return v43;
                end) ~= nil;
            else
                v41 = false;
            end;

            if not (v37 or (v41 or (v38 ~= "Audience" or (u1.Holding() or State.EncoreOn())))) then
                u2.Toast("Every chair is taken right now. The next open one is yours!", "Info");
                v37 = true;
            end;

            if v41 and (v38 == "Audience" and (not State.EncoreOn() and #u2.Stack == 0)) then
                local Call = u3.Actions.Call;
                local v44 = {};
                local v45 = State.Phase();
                local v46;

                if v45 == "Prepare" and true or v45 == "Performing" then
                    local v47 = State.Current and State.Current.Session;
                    local u48;

                    if type(v47) == "table" then
                        u48 = v47.SongId or nil;
                    else
                        u48 = nil;
                    end;

                    local success, result = pcall(function() -- Line: 116
                        -- upvalues: u3 (ref), u48 (copy)
                        return u3.Audio:IsReady(u48);
                    end);
                    v46 = success and result ~= true and true or false or nil;
                else
                    v46 = nil;
                end;

                v44.tuning = v46;
                local v49 = Call("AutoSeat", v44);

                if v49.ok then
                    seated(type(v49.data) == "table" and (v49.data or {}) or {});

                    return;
                end;

                if v49.err == "Done" then
                    return;
                end;

                task.wait(1);
            end;

            task.wait(0.5);
        end;
    end;

    task.spawn(function() -- Line: 180
        -- upvalues: u3 (copy), State (copy), seated (copy), u1 (ref), waitForChair (copy)
        while not u3.Settings.IsLoaded() or State.Current == nil do
            task.wait();
        end;

        local v50 = 0;
        local v51 = nil;
        local v52 = true;

        while v50 < 20 do
            if State.EncoreOn() then
                task.wait(1);
            else
                v50 = v50 + 1;
                local Call = u3.Actions.Call;
                local v53 = {};
                local v54 = State.Phase();
                local v55;

                if v54 == "Prepare" and true or v54 == "Performing" then
                    local v56 = State.Current and State.Current.Session;
                    local u57;

                    if type(v56) == "table" then
                        u57 = v56.SongId or nil;
                    else
                        u57 = nil;
                    end;

                    local success, result = pcall(function() -- Line: 116
                        -- upvalues: u3 (ref), u57 (copy)
                        return u3.Audio:IsReady(u57);
                    end);
                    v55 = success and result ~= true and true or false or nil;
                else
                    v55 = nil;
                end;

                v53.tuning = v55;
                local v58 = Call("AutoSeat", v53);

                if v58.ok then
                    v51 = type(v58.data) == "table" and v58.data or {};
                    break;
                end;

                if v58.err == "Full" or v58.err == "Done" then
                    v52 = v58.err == "Full";
                    break;
                end;

                if v58.err == "Encore" then
                    v50 = v50 - 1;
                end;

                task.wait(1);
            end;
        end;

        if v51 then
            seated(v51);
        end;

        u1.Done = true;

        if not v51 and v52 then
            waitForChair();
        end;
    end);
end;

return u1;