-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Net = require(Shared.Net);
local u1 = {};
local u2 = {};
local u3 = {
    Ftue = true,
    Hint = true
};
local u4 = { 2, 4, 8 };
u1.Queued = u3;
u1.Stats = {
    Queued = 0,
    Retried = 0,
    GaveUp = 0
};

local function invoke(u5) -- Line: 30
    -- upvalues: Net (copy)
    local success, result = pcall(function() -- Line: 31
        -- upvalues: Net (ref), u5 (copy)
        return Net.Function("Action"):InvokeServer(u5);
    end);

    return (not success or type(result) ~= "table") and {
        ok = false,
        err = "Connection problem. Try again."
    } or result;
end;

local u6 = {};

local function runQueue(p7) -- Line: 42
    -- upvalues: u6 (copy), invoke (copy), u4 (copy), u1 (copy), u2 (copy)
    local v8 = u6[p7];

    while v8 and #v8 > 0 do
        local table_remove_ret = table.remove(v8, 1);
        local v9 = invoke(table_remove_ret.Req);
        local v10 = 0;

        while not (v9 and v9.ok) and v10 < #u4 do
            v10 = v10 + 1;
            local Stats = u1.Stats;
            Stats.Retried = Stats.Retried + 1;
            task.wait(u4[v10]);
            v9 = invoke(table_remove_ret.Req);
        end;

        if not (v9 and v9.ok) then
            local Stats = u1.Stats;
            Stats.GaveUp = Stats.GaveUp + 1;
        end;

        if table_remove_ret.Thread then
            task.spawn(table_remove_ret.Thread, v9);
        end;
    end;

    u2[p7] = nil;
    u6[p7] = nil;
end;

function u1.Call(p11, p12, p13) -- Line: 65
    -- upvalues: u1 (copy), u3 (copy), u6 (copy), u2 (copy), runQueue (copy), invoke (copy)
    if p11 == u1 then
        p11 = p12;
        p12 = p13;
    end;

    local v14 = p12 and table.clone(p12) or {};
    v14.action = p11;

    if not u3[p11] then
        if u2[p11] then
            return {
                ok = false,
                err = "Please wait..."
            };
        end;

        u2[p11] = true;
        local v15 = invoke(v14);
        u2[p11] = nil;

        return v15;
    end;

    local v16 = u6[p11];

    if not v16 then
        v16 = {};
        u6[p11] = v16;
    end;

    local v17 = {
        Req = v14,
        Thread = coroutine.running()
    };
    table.insert(v16, v17);
    local Stats = u1.Stats;
    Stats.Queued = Stats.Queued + 1;

    if not u2[p11] then
        u2[p11] = true;
        task.defer(runQueue, p11);
    end;

    return coroutine.yield();
end;

return u1;