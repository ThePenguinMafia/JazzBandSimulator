-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Countdown = require(script.Parent.Countdown);
local u1 = {
    Ends = 1797040800,
    Looks = { "Outfit_Lava", "Finish_Lava", "Stand_BlackGold", "Stand_Lava" }
};
local u2 = {};

for _, v in u1.Looks do
    u2[v] = true;
end;

u1.DevShift = 0;
local u3 = RunService:IsStudio();

local function shift(p4) -- Line: 51
    return (type(p4) ~= "number" or p4 ~= p4) and 0 or p4;
end;

function u1.Now() -- Line: 56
    -- upvalues: u3 (copy), u1 (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();

    if u3 then
        local DevShift = u1.DevShift;
        local v5 = (type(DevShift) ~= "number" or DevShift ~= DevShift) and 0 or DevShift;
        local Attribute = workspace:GetAttribute("JBS_LimitedShift");
        ServerTimeNow = ServerTimeNow + (v5 + ((type(Attribute) ~= "number" or Attribute ~= Attribute) and 0 or Attribute));
    end;

    return ServerTimeNow;
end;

function u1.IsLimited(p6) -- Line: 65
    -- upvalues: u2 (copy)
    local v7;

    if type(p6) == "string" then
        v7 = u2[p6] == true;
    else
        v7 = false;
    end;

    return v7;
end;

function u1.Running(p8) -- Line: 70
    -- upvalues: u1 (copy)
    local v9;

    if type(p8) == "number" and p8 == p8 then
        v9 = p8 < u1.Ends;
    else
        v9 = false;
    end;

    return v9;
end;

function u1.OnSale(p10, p11) -- Line: 75
    -- upvalues: u1 (copy)
    return not u1.IsLimited(p10) or u1.Running(p11);
end;

function u1.Left(p12: number) -- Line: 81
    -- upvalues: Countdown (copy), u1 (copy)
    return Countdown.Shown(u1.Ends - p12);
end;

function u1.Format(p13) -- Line: 89
    local v14;

    if type(p13) == "number" and p13 == p13 then
        local math_floor_ret = math.floor(p13);
        v14 = math.clamp(math_floor_ret, 0, 8553600);
    else
        v14 = 0;
    end;

    local math_ceil_ret = math.ceil(v14 / 60);

    return string.format("%dd %02dh %02dm", math_ceil_ret // 1440, math_ceil_ret // 60 % 24, math_ceil_ret % 60);
end;

function u1.Clock(p15: number) -- Line: 99
    -- upvalues: u1 (copy)
    return u1.Format(u1.Left(p15));
end;

function u1.Wait(p16: number, p17: number) -- Line: 104
    -- upvalues: Countdown (copy), u1 (copy)
    return Countdown.Wait(u1.Ends - p16, p17);
end;

return u1;