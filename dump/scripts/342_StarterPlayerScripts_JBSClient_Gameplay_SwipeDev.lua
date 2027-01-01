-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Swipe = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Swipe"));
local Clock = require(script.Parent.Parent.Core.Clock);
local Input = require(script.Parent.Input);
local u1 = {
    Last = nil
};

return function(u2, u3, u4, u5) -- Line: 25
    -- upvalues: RunService (copy), u1 (copy), Swipe (copy), Input (copy), Clock (copy)
    if not RunService:IsStudio() then
        return false;
    end;

    if type(u2) ~= "table" then
        return {
            Info = u3.TouchInfo().Swipe,
            Last = u1.Last
        };
    end;

    if not u4() then
        return false;
    end;

    local function held() -- Line: 36
        -- upvalues: u4 (copy)
        local v6 = u4();

        for i, v in not v6 and {} or v6.Holding do
            local v7 = v6.Chart.Notes[v];

            if v7 and (v7.Flick and not v6.Flicked[v]) then
                return i, v7;
            end;
        end;

        return nil, nil;
    end;

    local function swipeNow(p8) -- Line: 46
        -- upvalues: u2 (copy), u5 (copy), Swipe (ref), u3 (copy), Input (ref), u1 (ref)
        local v9 = { u2.Lane or p8 };
        local os_clock_ret = os.clock();
        local v10 = {};
        local v11 = {};

        for _, v in type(u2.Others) ~= "table" and {} or u2.Others do
            table.insert(v9, v);
        end;

        local v12 = tonumber(u2.Dx) or 40;
        local v13 = tonumber(u2.Dy) or 0;
        local v14 = tonumber(u2.Ms) or 120;

        for i, v in v9 do
            local v15;

            if u5.Layout == "Split" then
                v15 = u5.Split[v] and u5.Split[v].Pad;
            else
                v15 = u5.Pads[v];
            end;

            if v15 then
                v15 = v15.AbsoluteSize.X;
            end;

            v11[i] = Swipe.New(v15, 0, 0, os_clock_ret);
            v10[i] = {
                Fired = false,
                Dir = 0,
                Played = false,
                Lane = v,
                Need = v11[i].Need
            };
        end;

        for i = 1, 8 do
            local v16 = i;

            for i2, v in v9 do
                local v17, v18 = Swipe.Feed(v11[i2], v12 * v16 / 8, v13 * v16 / 8, os_clock_ret + v14 / 1000 * v16 / 8);

                if v17 and not v10[i2].Fired then
                    local v19 = v10[i2];
                    v10[i2].Fired = true;
                    v19.Dir = v18;
                    v10[i2].Played = u3.Swipe(v, Input.PressTime()) == true;
                end;
            end;
        end;

        u1.Last = v10;

        return v10;
    end;

    if u2.Wait ~= true then
        return swipeNow((held()));
    end;

    local u20 = tonumber(u2.Before) or 0.1;
    local u21 = os.clock() + (tonumber(u2.Secs) or 30);
    u1.Last = "waiting";
    task.spawn(function() -- Line: 74
        -- upvalues: u4 (copy), u21 (copy), held (copy), Clock (ref), Input (ref), u20 (copy), swipeNow (copy), u1 (ref)
        while u4() and os.clock() < u21 do
            local v22, v23 = held();

            if v22 and Clock.JudgeTime(u4().Session, Input.PressTime()) >= (v23.FlickT or v23.T) - u20 then
                swipeNow(v22);

                return;
            end;

            task.wait();
        end;

        u1.Last = "no expressive note held";
    end);

    return true;
end;