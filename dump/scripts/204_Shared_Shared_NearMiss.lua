-- Decompiled with Potassium's decompiler.

local u1 = {
    REACH = 0.15,
    DEBOUNCE = 0.15,
    BOUNCE_UP = 0.06,
    TAP = 0.1,
    PLAY_WINDOW = 0.3
};

local function bounce(p2: table) -- Line: 56
    -- upvalues: u1 (copy)
    if p2.HitAt and (p2.T >= p2.HitAt and p2.T - p2.HitAt < u1.DEBOUNCE) then
        return true;
    end;

    local v3;

    if p2.UpAt == nil or p2.T < p2.UpAt then
        v3 = false;
    else
        v3 = p2.T - p2.UpAt < u1.BOUNCE_UP;
    end;

    return v3;
end;

function u1.Decide(p4: table) -- Line: 68
    -- upvalues: u1 (copy)
    local v5;

    if p4.HitAt and (p4.T >= p4.HitAt and p4.T - p4.HitAt < u1.DEBOUNCE) then
        v5 = true;
    elseif p4.UpAt == nil or p4.T < p4.UpAt then
        v5 = false;
    else
        v5 = p4.T - p4.UpAt < u1.BOUNCE_UP;
    end;

    if v5 or p4.Held and p4.Used then
        return "ignore", nil, nil;
    end;

    local v6 = p4.MaxW + u1.REACH;
    local Ahead = p4.Ahead;
    local v7 = not Ahead and 0 or p4.T - Ahead.T;

    if Ahead and v7 >= 0 then
        return "spend", Ahead.I, v7;
    end;

    local Behind = p4.Behind;

    if Behind and Behind.Passed then
        local v8 = p4.T - Behind.T;

        if v8 > 0 and v8 <= v6 then
            if Behind.Shown then
                return "free", nil, nil;
            end;

            return "late", Behind.I, v8;
        end;
    end;

    if Ahead and not p4.Held then
        return "spend", Ahead.I, v7;
    end;

    return "free", nil, nil;
end;

function u1.HeldAt(p9: table, p10: table, p11: table, p12: number) -- Line: 100
    local v13 = false;
    local v14 = false;

    for _, v in p9 do
        local v15 = p10[v];

        if v15 and p12 < v15.T + v15.Hold then
            v13 = v13 or p11[v] == true;
            v14 = true;
        end;
    end;

    return v14, v13;
end;

u1.LOCK_EDGE = 0.03;
u1.LOCK_CHORD = 0.08;

function u1.Lock(p16: table?, p17: table?) -- Line: 129
    return p17 and p17.Hold > 0 and p17.T + p17.Hold > (not p16 and (-1 / 0) or p16.T) and {
        T = p17.T + p17.Hold,
        From = p17.T
    } or p16;
end;

function u1.Locked(p18: table?, p19: number, p20: table?, p21: number, p22: boolean?) -- Line: 138
    -- upvalues: u1 (copy)
    if not p18 or p18.T <= p19 then
        return false;
    end;

    if p20 == nil then
        return p18.From - p21 <= p19;
    end;

    if p22 then
        return false;
    end;

    local v23;

    if p20.T < p18.T - u1.LOCK_EDGE then
        v23 = math.abs(p20.T - p18.From) > u1.LOCK_CHORD;
    else
        v23 = false;
    end;

    return v23;
end;

function u1.Playable(p24: table, p25: number, p26: number?, p27: number?, p28: boolean?) -- Line: 157
    -- upvalues: u1 (copy)
    local v29 = p26 or u1.PLAY_WINDOW;
    local v30 = not p27 and (-1 / 0) or p27 - 1e-6;
    local v31 = #p24 + 1;
    local v32 = 1;

    while v32 < v31 do
        local v33 = (v32 + v31) // 2;

        if p24[v33].T < p25 - v29 then
            v32 = v33 + 1;
        else
            v31 = v33;
        end;
    end;

    for i = v32, #p24 do
        if p24[i].T > p25 + v29 then
            break;
        end;

        if v30 <= p24[i].T then
            return true;
        end;

        local _ = i;
    end;

    local v34 = v32 - 1;

    if p28 then
        v32 = math.max(1, v32 - 32);
    end;

    for i = v34, v32, -1 do
        local v35 = p24[i];

        if v30 <= v35.T and p25 <= v35.T + (v35.Hold or 0) + v29 then
            return true;
        end;

        local _ = i;
    end;

    return false;
end;

function u1.Simulate(u36: table, p37: table, u38: number, u39: table?, u40: any) -- Line: 194
    -- upvalues: u1 (copy)
    local u41 = {};
    local u42 = {};
    local v43 = {};
    local u44 = {
        Hits = 0,
        Misses = 0,
        Spent = 0,
        Readouts = {},
        Judged = u41
    };
    local u45 = nil;

    local function holdOf(p46: number) -- Line: 208
        -- upvalues: u39 (copy)
        return not (u39 and u39[p46]) and 0 or u39[p46];
    end;

    local function durOf(p47: number) -- Line: 211
        -- upvalues: u40 (copy), u1 (ref)
        if type(u40) == "number" then
            return u40;
        end;

        if type(u40) == "table" and u40[p47] then
            return u40[p47];
        end;

        return u1.TAP;
    end;

    local function endOf(p48: number) -- Line: 219
        -- upvalues: u41 (copy), u36 (copy), u39 (copy)
        if u41[p48] == "Hit" then
            return u36[p48] + (not (u39 and u39[p48]) and 0 or u39[p48]);
        end;

        return u36[p48];
    end;

    local function done(p49: number) -- Line: 222
        -- upvalues: u45 (ref), u36 (copy)
        if u45 == nil or u36[p49] >= u36[u45] then
            u45 = p49;
        end;
    end;

    local function timeouts(p50: number) -- Line: 227
        -- upvalues: u36 (copy), u41 (copy), u38 (copy), u42 (copy), u44 (copy), u45 (ref)
        for i, v in u36 do
            if not u41[i] and v + u38 < p50 then
                u41[i] = "Miss";
                u42[i] = true;
                local v51 = u44;
                v51.Misses = v51.Misses + 1;
                table.insert(u44.Readouts, "MISS");

                if u45 == nil or u36[i] >= u36[u45] then
                    u45 = i;
                end;
            end;
        end;
    end;

    local function ms(p52: number) -- Line: 238
        return string.format("%+d", (math.floor(p52 * 1000 + 0.5)));
    end;

    local v53 = nil;
    local v54 = nil;

    for i, v in p37 do
        timeouts(v);
        local v55 = i;
        local v56 = v;
        local v57 = (1 / 0);
        local v58 = nil;

        for i2, v2 in u36 do
            if not u41[i2] then
                local math_abs_ret = math.abs(v56 - v2);

                if math_abs_ret <= u38 and math_abs_ret < v57 then
                    v58 = i2;
                    v57 = math_abs_ret;
                end;
            end;
        end;

        if v58 then
            u41[v58] = "Hit";
            u44.Hits = u44.Hits + 1;

            if (not (u39 and u39[v58]) and 0 or u39[v58]) > 0 then
                local v59;

                if type(u40) == "number" then
                    v59 = u40;
                elseif type(u40) == "table" and u40[v55] then
                    v59 = u40[v55];
                else
                    v59 = u1.TAP;
                end;

                v54 = math.max(v56 + v59, u36[v58] + (not (u39 and u39[v58]) and 0 or u39[v58]));
            else
                local v60;

                if type(u40) == "number" then
                    v60 = u40;
                elseif type(u40) == "table" and u40[v55] then
                    v60 = u40[v55];
                else
                    v60 = u1.TAP;
                end;

                v54 = v56 + v60;
            end;

            local Readouts = u44.Readouts;
            local v61 = "HIT " .. string.format("%+d", (math.floor((v56 - u36[v58]) * 1000 + 0.5)));
            table.insert(Readouts, v61);

            if u45 == nil or u36[v58] >= u36[u45] then
                u45 = v58;
                v53 = v56;
            else
                v53 = v56;
            end;
        else
            local v62 = (1 / 0);
            local v63 = nil;

            for i2, v2 in u36 do
                if not u41[i2] then
                    local math_abs_ret = math.abs(v56 - v2);

                    if math_abs_ret <= u38 + u1.REACH and math_abs_ret < v62 then
                        v63 = i2;
                        v62 = math_abs_ret;
                    end;
                end;
            end;

            local v64 = u45;
            local Decide = u1.Decide;
            local v65 = {
                T = v56,
                MaxW = u38,
                Ahead = v63 and {
                    I = v63,
                    T = u36[v63]
                } or nil
            };
            local v66;

            if v64 then
                v66 = {
                    I = v64
                };
                local v67;

                if u41[v64] == "Hit" then
                    v67 = u36[v64] + (not (u39 and u39[v64]) and 0 or u39[v64]);
                else
                    v67 = u36[v64];
                end;

                v66.T = v67;
                v66.Passed = u42[v64] == true;
                v66.Shown = v43[v64] == true;
            else
                v66 = nil;
            end;

            v65.Behind = v66;
            v65.HitAt = v53;
            local v68;

            if v54 and v54 <= v56 then
                v68 = v54;
            else
                v68 = nil;
            end;

            v65.UpAt = v68;
            local v69, v70, v71 = Decide(v65);

            if v69 == "spend" and (v70 and v71) then
                u41[v70] = "Miss";
                v43[v70] = true;
                u44.Misses = u44.Misses + 1;
                u44.Spent = u44.Spent + 1;
                local Readouts = u44.Readouts;
                local v72 = (v71 < 0 and "EARLY " or "LATE ") .. string.format("%+d", (math.floor(v71 * 1000 + 0.5))) .. " MISS";
                table.insert(Readouts, v72);

                if u45 == nil or u36[v70] >= u36[u45] then
                    u45 = v70;
                end;
            elseif v69 == "late" and (v70 and v71) then
                v43[v70] = true;
                local Readouts = u44.Readouts;
                local v73 = "LATE " .. string.format("%+d", (math.floor(v71 * 1000 + 0.5))) .. " MISS";
                table.insert(Readouts, v73);
            end;
        end;
    end;

    timeouts((1 / 0));

    return u44;
end;

return u1;