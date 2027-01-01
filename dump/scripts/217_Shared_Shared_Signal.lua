-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 9
    -- upvalues: u1 (copy)
    return setmetatable({
        _handlers = {}
    }, u1);
end;

function u1.Connect(p2: table, u3: function) -- Line: 13
    local _handlers = p2._handlers;
    table.insert(_handlers, u3);

    return {
        Disconnect = function() -- Line: 17, Name: Disconnect
            -- upvalues: _handlers (copy), u3 (copy)
            local table_find_ret = table.find(_handlers, u3);

            if table_find_ret then
                table.remove(_handlers, table_find_ret);
            end;
        end
    };
end;

function u1.Once(p4: table, u5: function) -- Line: 26
    local u6 = nil;
    u6 = p4:Connect(function(...) -- Line: 28
        -- upvalues: u6 (ref), u5 (copy)
        u6.Disconnect();
        u5(...);
    end);

    return u6;
end;

function u1.Fire(p7, ...) -- Line: 35
    for _, v in table.clone(p7._handlers) do
        local success, result = pcall(v, ...);

        if not success then
            warn("[JBS] signal handler error:", result);
        end;
    end;
end;

function u1.Wait(p8) -- Line: 44
    local coroutine_running_ret = coroutine.running();
    p8:Once(function(...) -- Line: 46
        -- upvalues: coroutine_running_ret (copy)
        task.spawn(coroutine_running_ret, ...);
    end);

    return coroutine.yield();
end;

return u1;