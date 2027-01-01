-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Signal = require(Shared.Signal);
local Config = require(Shared.Config);
local Settings = require(script.Parent:WaitForChild("Settings"));
local Device = require(script.Parent:WaitForChild("Device"));
local u7 = {
    Changed = Signal.new(),

    Resolve = function(p1: any, p2: boolean?, p3: any) -- Line: 28, Name: Resolve
        if p1 == "On" then
            return true;
        end;

        if p1 == "Off" then
            return false;
        end;

        local v4;

        if p2 == true then
            v4 = p3 ~= false;
        else
            v4 = false;
        end;

        return v4;
    end,

    Choose = function(p5: boolean, p6: boolean) -- Line: 40, Name: Choose
        return p5 == p6 and "Auto" or (p5 and "On" or "Off");
    end
};

function u7.Low() -- Line: 47
    -- upvalues: Settings (copy), u7 (copy), Device (copy), Config (copy)
    local v8 = Settings.Get();
    local Resolve = u7.Resolve;
    local v9;

    if type(v8) == "table" then
        v9 = v8.LowDetail;
    else
        v9 = nil;
    end;

    return Resolve(v9, Device.Lean, Config.LowDetailAuto);
end;

function u7.Auto() -- Line: 52
    -- upvalues: u7 (copy), Device (copy), Config (copy)
    return u7.Resolve("Auto", Device.Lean, Config.LowDetailAuto);
end;

function u7.Lean() -- Line: 56
    -- upvalues: Device (copy), u7 (copy)
    return Device.Lean or u7.Low();
end;

local u10 = u7.Low();
Settings.Changed:Connect(function(p11, p12) -- Line: 62
    -- upvalues: u7 (copy), u10 (ref)
    if type(p12) == "table" and not p12.LowDetail then
        return;
    end;

    local v13 = u7.Low();

    if v13 ~= u10 then
        u10 = v13;
        u7.Changed:Fire(v13);
    end;
end);

return u7;