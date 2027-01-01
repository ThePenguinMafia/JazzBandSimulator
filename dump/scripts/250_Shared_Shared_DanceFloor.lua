-- Decompiled with Potassium's decompiler.

local Config = require(script.Parent:WaitForChild("Config"));
local u10 = {
    Find = function() -- Line: 13, Name: Find
        local JazzClub = workspace:FindFirstChild("JazzClub");

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("Activities");
        end;

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("DanceFloor");
        end;

        if JazzClub and JazzClub:IsA("BasePart") then
            return JazzClub;
        end;

        return nil;
    end,

    Near = function(p1: userdata?, p2: vector?, p3: boolean?, p4: number?) -- Line: 21, Name: Near
        -- upvalues: Config (copy)
        if p3 or (not p1 or typeof(p2) ~= "Vector3") then
            return false;
        end;

        local v5 = Config.DanceFloor or {};
        local v6 = p4 or (v5.Margin or 4);
        local v7 = p1.CFrame:PointToObjectSpace(p2);
        local v8 = p1.Size / 2;
        local v9;

        if math.abs(v7.X) <= v8.X + v6 and (math.abs(v7.Z) <= v8.Z + v6 and v7.Y > -2) then
            v9 = v7.Y < (v5.Height or 8);
        else
            v9 = false;
        end;

        return v9;
    end
};

function u10.PlayerNear(p11: userdata?, p12: userdata?) -- Line: 33
    -- upvalues: u10 (copy)
    if p11 then
        p11 = p11.Character;
    end;

    local v13;

    if p11 then
        v13 = p11:FindFirstChild("HumanoidRootPart");
    else
        v13 = p11;
    end;

    if p11 then
        p11 = p11:FindFirstChildOfClass("Humanoid");
    end;

    if v13 and (v13:IsA("BasePart") and p11) then
        return u10.Near(p12 or u10.Find(), v13.Position, p11.SeatPart ~= nil);
    end;

    return false;
end;

return u10;