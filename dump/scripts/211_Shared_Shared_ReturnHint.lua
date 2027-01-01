-- Decompiled with Potassium's decompiler.

local Chairs = require(script.Parent.Chairs);
local u12 = {
    Id = "ReturnJoin",
    SettleSeconds = 20,

    Returning = function(p1, p2, p3, p4) -- Line: 30, Name: Returning
        if p4 then
            return false;
        end;

        if not p3 then
            return nil;
        end;

        local v5 = tonumber(p2) or 0;
        local v6;

        if p1 == true then
            v6 = true;
        elseif v5 == v5 then
            v6 = v5 > 0;
        else
            v6 = false;
        end;

        return v6;
    end,

    OpenChairs = function(p7, p8) -- Line: 43, Name: OpenChairs
        -- upvalues: Chairs (copy)
        local v9 = type(p7) ~= "table" and {} or p7;
        local v10 = type(p8) ~= "table" and {} or p8;
        local v11 = 0;

        for _, v in Chairs.List do
            if v9[v.Id] == nil and v10[v.Id] == nil then
                v11 = v11 + 1;
            end;
        end;

        return v11;
    end
};

function u12.Check(p13) -- Line: 63
    -- upvalues: u12 (copy)
    if type(p13) ~= "table" then
        return false, "Bad";
    end;

    if p13.Returning ~= true then
        return false, "FirstVisit";
    end;

    if p13.Shown then
        return false, "Shown";
    end;

    if p13.Joined then
        return false, "Joined";
    end;

    local v14 = tonumber(p13.Since) or 0;

    if not p13.Answered or (p13.Holding or (v14 ~= v14 or v14 < u12.SettleSeconds)) then
        return false, "Settling";
    end;

    if p13.Encore then
        return false, "Encore";
    end;

    if p13.State ~= "Audience" then
        return false, "NotAudience";
    end;

    if (tonumber(p13.OpenChairs) or 0) <= 0 then
        return false, "Full";
    end;

    if p13.OtherHint then
        return false, "OtherHint";
    end;

    if p13.Calm then
        return true;
    end;

    return false, "Busy";
end;

u12.Text = "Welcome back! Pick an open chair and play with the band.";
u12.StreetText = "Welcome back! Walk in through the front doors, or join the band from here.";

function u12.TextFor(p15, p16) -- Line: 103
    -- upvalues: u12 (copy)
    if p15 ~= nil and type(p16) == "table" then
        local v17 = tonumber(p16.X0);
        local v18 = tonumber(p16.X1);
        local v19 = tonumber(p16.Z0);
        local v20 = tonumber(p16.Z1);

        if v17 and (v18 and (v19 and (v20 and (v17 <= p15.X and (p15.X <= v18 and (v19 < p15.Z and p15.Z <= v20 + 4)))))) then
            return u12.StreetText;
        end;
    end;

    return u12.Text;
end;

function u12.Done(p21) -- Line: 115
    return (p21 == "Queued" or (p21 == "Active" or p21 == "Returning")) and true or p21 == "Saved";
end;

return u12;