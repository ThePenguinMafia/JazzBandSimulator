-- Decompiled with Potassium's decompiler.

local u1 = {
    Changed = require(game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared").Signal).new()
};
local u2 = { 0.3, 1.2 };

function u1.Start() -- Line: 11
    -- upvalues: u1 (copy), u2 (copy)
    task.spawn(function() -- Line: 12
        -- upvalues: u1 (ref), u2 (ref)
        local JazzClub = workspace:WaitForChild("JazzClub", 60);

        if JazzClub then
            JazzClub = JazzClub:WaitForChild("Stage", 60);
        end;

        if JazzClub then
            JazzClub = JazzClub:WaitForChild("Markers", 60);
        end;

        if not JazzClub then
            return;
        end;

        local function watch(p3) -- Line: 19
            -- upvalues: u1 (ref), u2 (ref)
            p3:GetAttributeChangedSignal("Spot"):Connect(function() -- Line: 20
                -- upvalues: u1 (ref), u2 (ref)
                u1.Changed:Fire();

                for _, v in u2 do
                    task.delay(v, function() -- Line: 23
                        -- upvalues: u1 (ref)
                        u1.Changed:Fire();
                    end);
                end;
            end);
        end;

        for _, child in JazzClub:GetChildren() do
            child:GetAttributeChangedSignal("Spot"):Connect(function() -- Line: 20
                -- upvalues: u1 (ref), u2 (ref)
                u1.Changed:Fire();

                for _, v in u2 do
                    task.delay(v, function() -- Line: 23
                        -- upvalues: u1 (ref)
                        u1.Changed:Fire();
                    end);
                end;
            end);
        end;

        JazzClub.ChildAdded:Connect(watch);
    end);
end;

return u1;