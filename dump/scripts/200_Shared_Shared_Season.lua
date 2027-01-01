-- Decompiled with Potassium's decompiler.

local u3 = {
    Xmas = true,

    IsXmasSong = function(p1) -- Line: 22, Name: IsXmasSong
        local v2;

        if type(p1) == "table" then
            v2 = p1.Season == "Xmas";
        else
            v2 = false;
        end;

        return v2;
    end
};

function u3.XmasSong(p4) -- Line: 28
    -- upvalues: u3 (copy)
    local v5;

    if u3.Xmas == true then
        v5 = u3.IsXmasSong(p4);
    else
        v5 = false;
    end;

    return v5;
end;

return u3;