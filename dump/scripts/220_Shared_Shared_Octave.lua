-- Decompiled with Potassium's decompiler.

return {
    From = function(p1: number?, p2: number?) -- Line: 10, Name: From
        return p1 and p2 and (p1 < p2 and -1 or 1) or (p1 and 1 or (p2 and -1 or 0));
    end,

    Read = function(p3) -- Line: 18, Name: Read
        if p3 == nil then
            return 0;
        end;

        if typeof(p3) == "number" and (p3 == p3 and (math.floor(p3) == p3 and (p3 >= -1 and p3 <= 1))) then
            return p3;
        end;

        return nil;
    end
};