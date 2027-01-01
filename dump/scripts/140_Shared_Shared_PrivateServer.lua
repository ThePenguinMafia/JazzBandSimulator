-- Decompiled with Potassium's decompiler.

return {
    ATTRIBUTE = "JBS_PrivateOwner",

    OwnerOf = function(p1, p2) -- Line: 14, Name: OwnerOf
        if type(p1) ~= "string" or p1 == "" then
            return nil;
        end;

        if type(p2) == "number" and (p2 == p2 and p2 > 0) then
            return p2;
        end;

        return nil;
    end,

    IsOwner = function(p3: number?, p4: any) -- Line: 25, Name: IsOwner
        local v5;

        if p3 == nil or type(p4) ~= "number" then
            v5 = false;
        else
            v5 = p4 == p3;
        end;

        return v5;
    end,

    OwnersEntry = function(p6) -- Line: 31, Name: OwnersEntry
        local v7;

        if type(p6) == "number" then
            v7 = p6 < 0;
        else
            v7 = false;
        end;

        return v7;
    end
};