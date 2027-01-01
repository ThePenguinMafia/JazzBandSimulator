-- Decompiled with Potassium's decompiler.

return {
    Pick = function(p1, p2) -- Line: 9, Name: Pick
        local v3 = type(p1) == "table" and p1 and p1 or nil;
        local v4 = type(p2) == "table" and p2 and p2 or nil;

        return v3 and v4 and ((tonumber(v3.At) or 0) > (tonumber(v4.At) or 0) and "Duet" or "Encore") or (v3 and "Encore" or (v4 and "Duet" or nil));
    end,

    Order = function(p5: table?, p6: table?) -- Line: 26, Name: Order
        local v7 = {};

        for i, v in p5 or {} do
            local v8 = {
                Side = 0,
                Entry = v,
                At = tonumber(v.At) or 0,
                I = i
            };
            table.insert(v7, v8);
        end;

        for i, v in p6 or {} do
            local v9 = {
                Side = 1,
                Entry = v,
                At = tonumber(v.At) or 0,
                I = i
            };
            table.insert(v7, v9);
        end;

        table.sort(v7, function(p10, p11) -- Line: 34
            if p10.At ~= p11.At then
                return p10.At < p11.At;
            end;

            if p10.Side == p11.Side then
                return p10.I < p11.I;
            end;

            return p10.Side < p11.Side;
        end);
        local v12 = {};

        for _, v in v7 do
            table.insert(v12, v.Entry);
        end;

        return v12;
    end
};