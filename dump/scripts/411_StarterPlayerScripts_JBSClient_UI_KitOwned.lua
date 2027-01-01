-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Progression = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Progression"));
local u1 = {};

local function passHeld(p2, p3) -- Line: 17
    if type(p3) ~= "string" or type(p2) ~= "function" then
        return false;
    end;

    local success, result = pcall(p2, p3);

    if success then
        success = result == true;
    end;

    return success;
end;

function u1.Look(p4, p5, p6) -- Line: 25
    -- upvalues: Progression (copy)
    if type(p5) ~= "string" then
        return false;
    end;

    if type(p4) == "table" and Progression.OwnedIn(p4.Owned, p5) then
        return true;
    end;

    local v7 = Progression.CosmeticById[p5];

    if type(v7) ~= "table" then
        return false;
    end;

    local OldPass = v7.OldPass;
    local v8;

    if type(OldPass) == "string" and type(p6) == "function" then
        local v9;
        v8, v9 = pcall(p6, OldPass);

        if v8 then
            v8 = v9 == true;
        end;
    else
        v8 = false;
    end;

    if not v8 then
        local Pass = v7.Pass;

        if type(Pass) ~= "string" or type(p6) ~= "function" then
            return false;
        end;

        local v10;
        v8, v10 = pcall(p6, Pass);

        if v8 then
            v8 = v10 == true;
        end;
    end;

    return v8;
end;

function u1.All(p11, p12, p13) -- Line: 39
    -- upvalues: u1 (copy)
    if type(p12) ~= "table" then
        return false;
    end;

    for _, v in p12 do
        if not u1.Look(p11, v, p13) then
            return false;
        end;
    end;

    return true;
end;

function u1.Count(p14, p15, p16) -- Line: 51
    -- upvalues: u1 (copy)
    local v17 = 0;

    if type(p15) == "table" then
        for _, v in p15 do
            v17 = v17 + (u1.Look(p14, v, p16) and 1 or 0);
        end;
    end;

    return v17;
end;

return u1;