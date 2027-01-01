-- Decompiled with Potassium's decompiler.

return {
    Level = function(p1: table?, p2: number, p3: number, p4: boolean?, p5: number?) -- Line: 12, Name: Level
        local v6 = 0;
        local v7 = 0;

        for _, v in p1 or {} do
            if v == v and v > 0 then
                v6 = math.max(v6, v);
                v7 = v7 + v ^ (p3 * 2);
            end;
        end;

        if v6 <= 0 then
            return p5 or 0.7, p2;
        end;

        if p4 then
            return v6, p2 * math.sqrt(v7) / v6 ^ p3;
        end;

        return v6, p2;
    end
};