-- Decompiled with Potassium's decompiler.

local u5 = {
    EARLY = 5,
    AFTER = 0.6,
    SPAN_EARLY = 1.2,
    SPAN_AFTER = 0.4,
    KEEP = 12,

    Listeners = function(p1: string, p2: number, p3: boolean?) -- Line: 39, Name: Listeners
        local v4;

        if p1 == "Live" then
            v4 = p2 > 1 and true or p3 == true;
        else
            v4 = false;
        end;

        return v4;
    end
};

function u5.Want(p6: table, p7: number, p8: number, p9: boolean) -- Line: 45
    -- upvalues: u5 (copy)
    if p6.Kind ~= "Live" then
        return false;
    end;

    if p9 or p8 > 0 then
        for _, v in p6.Windows or {} do
            if v.StartT - u5.EARLY <= p7 and (p7 <= v.EndT + u5.AFTER and (p8 > 0 or p7 < v.StartT)) then
                return true;
            end;
        end;

        for _, v in p6.Spans or {} do
            if v.StartT - u5.SPAN_EARLY <= p7 and (p7 <= v.EndT + u5.SPAN_AFTER and (p8 > 0 or p7 < v.StartT)) then
                return true;
            end;
        end;
    end;

    if p9 then
        for _, v in p6.Turns or {} do
            if not (v.Improv or (v.Role == "Comp" or not p6.Featured and v.StartT - u5.EARLY > p7)) and p7 <= v.EndT + u5.AFTER then
                return true;
            end;
        end;
    end;

    if p8 > 0 then
        for _, v in p6.Windows or {} do
            if p7 < v.StartT and v.StartT - p7 < u5.KEEP then
                return true;
            end;
        end;

        if p9 then
            for _, v in p6.Turns or {} do
                if not (v.Improv or (v.Role == "Comp" or (p7 >= v.StartT or v.StartT - p7 >= u5.KEEP))) then
                    return true;
                end;
            end;
        end;
    end;

    return false;
end;

return u5;