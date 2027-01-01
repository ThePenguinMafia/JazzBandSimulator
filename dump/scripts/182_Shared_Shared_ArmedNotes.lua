-- Decompiled with Potassium's decompiler.

return {
    Lead = function(p1: number?, p2: number) -- Line: 15, Name: Lead
        if p1 then
            return math.clamp(p1 + 0.08, 0.2, 1.5);
        end;

        return p2;
    end,

    Horizon = function(p3: number, p4: number) -- Line: 24, Name: Horizon
        local v5 = math.max(1.2, p4 + 0.35) / math.max(p3, 0.001);

        return math.max(2, v5);
    end,

    Ahead = function(p6: function, p7: number, p8: number, p9: number) -- Line: 30, Name: Ahead
        local v10 = p7;
        local v11 = {};

        while #v11 < 6 do
            local v12 = p6(p7);

            if not (v12 and (#v11 <= 0 or v11[#v11].Segment ~= v12.Segment)) then
                break;
            end;

            table.insert(v11, v12);
            local EndBeat = v12.Segment.EndBeat;

            if p8 - 1e-6 <= EndBeat or p9 < EndBeat - v10 then
                break;
            end;

            p7 = EndBeat + 0.001;
        end;

        return v11;
    end,

    Keys = function(p13: table, p14: number, p15: function, p16: number, p17: table?) -- Line: 54, Name: Keys
        local v18 = {};

        for i, v in p13 do
            local v19 = v;
            local v20 = i;

            for i2 = 1, p14 do
                local v21 = v19.Pitches[i2];
                local v22;

                if v21 then
                    local v23 = {
                        P = p15(v21)
                    };
                    local v24;

                    if v20 > 1 then
                        v24 = p16;
                    else
                        v24 = nil;
                    end;

                    v23.N = v24;
                    v23.G = v20;
                    table.insert(v18, v23);
                    v22 = i2;
                else
                    v22 = i2;
                end;
            end;
        end;

        local v25 = p13[1];

        if p17 and v25 then
            for i, v in p17.Oct do
                local v26 = #p13 + i;
                local v27 = v;

                for i2 = 1, p14 do
                    local v28 = v25.Pitches[i2];
                    local v29;

                    if v28 then
                        local v30 = p15(v28);
                        local v31 = p17.Fit(v30, v27);

                        if v31 == v30 then
                            v29 = i2;
                        else
                            local v32 = {
                                P = v31
                            };
                            local v33;

                            if p17.Full == v27 then
                                v33 = nil;
                            else
                                v33 = p17.N;
                            end;

                            v32.N = v33;
                            v32.G = v26;
                            table.insert(v18, v32);
                            v29 = i2;
                        end;
                    else
                        v29 = i2;
                    end;
                end;
            end;
        end;

        return v18;
    end,

    Needs = function(p34: table, p35: number) -- Line: 85, Name: Needs
        local v36 = {};
        local v37 = {};

        for _, v in p34 do
            local Need = v.Need;

            if v.G then
                local v38 = v36[v.G];

                if not v38 then
                    v38 = {};
                    v36[v.G] = v38;
                end;

                local v39 = (v38[v.Key] or 0) + Need;
                local math_max_ret = math.max(p35, Need);
                Need = math.min(v39, math_max_ret);
                v38[v.Key] = Need;
            end;

            v37[v.Key] = math.max(v37[v.Key] or 0, Need);
        end;

        return v37;
    end,

    Borrow = function(p40: table, p41: number, p42: number) -- Line: 106, Name: Borrow
        local v43 = (1 / 0);
        local v44 = nil;

        for i, v in p40 do
            local math_abs_ret = math.abs(v.Root - p41);

            if math_abs_ret <= p42 and (math_abs_ret < v43 or math_abs_ret == v43 and (v44 ~= nil and v.Since < p40[v44].Since)) then
                v44 = i;
                v43 = math_abs_ret;
            end;
        end;

        return v44;
    end,

    Expired = function(p45: table, p46: number, p47: number) -- Line: 120, Name: Expired
        local v48 = nil;

        for i, v in p45 do
            if not v.Ready then
                return nil;
            end;

            if p47 < p46 - v.Since and (v48 == nil or v.Since < p45[v48].Since) then
                v48 = i;
            end;
        end;

        if #p45 >= 2 then
            return v48;
        end;

        return nil;
    end,

    Skip = function(p49: any, p50: string, p51: number, p52: string?, p53: number) -- Line: 135, Name: Skip
        local v54 = p52 and p49[p50] and p49[p50][p51];
        local v55;

        if v54 then
            v55 = v54[p52];
        else
            v55 = nil;
        end;

        return type(v55) ~= "number" and 0 or math.clamp(v55, 0, p53);
    end
};