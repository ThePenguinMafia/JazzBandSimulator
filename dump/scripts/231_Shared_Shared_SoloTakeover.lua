-- Decompiled with Potassium's decompiler.

local SoloCast = require(script.Parent.SoloCast);
local v1 = {};

local function slotKeys(p2) -- Line: 21
    local v3 = {};

    for i in p2 do
        local v4 = tonumber(i);

        if v4 then
            table.insert(v3, {
                N = v4,
                K = i
            });
        end;
    end;

    table.sort(v3, function(p5, p6) -- Line: 29
        return p5.N < p6.N;
    end);

    return v3;
end;

function v1.Sides(p7, p8, p9, u10) -- Line: 40
    -- upvalues: slotKeys (copy), SoloCast (copy)
    local v11 = {};

    if type(p7) ~= "table" or (type(p7.Slots) ~= "table" or (type(p8) ~= "table" or type(u10) ~= "function")) then
        return v11;
    end;

    for _, v in slotKeys(p8) do
        local u12 = p8[v.K];
        local v13 = p7.Slots[v.N];

        if not (SoloCast.IsSealed(u12) or (type(v13) ~= "table" or (type(v13.EndBeat) ~= "number" or type(p9) == "number" and v13.EndBeat - 1e-6 <= p9))) then
            local function gone(p14, p15) -- Line: 54
                -- upvalues: u12 (copy), u10 (copy)
                local v16;

                if type(p14) == "string" and (p15 ~= nil and u12.StandIn ~= true) then
                    v16 = u10(p14, p15) ~= true;
                else
                    v16 = false;
                end;

                return v16;
            end;

            local v17 = u12.Mode or "Written";

            if v17 == "Improv" then
                local Chair = u12.Chair;
                local UserId = u12.UserId;
                local v18;

                if type(Chair) == "string" and (UserId ~= nil and u12.StandIn ~= true) then
                    v18 = u10(Chair, UserId) ~= true;
                else
                    v18 = false;
                end;

                if v18 then
                    table.insert(v11, {
                        Partner = false,
                        Slot = v.N,
                        Chair = u12.Chair
                    });
                end;
            end;

            if u12.Partner ~= nil and (u12.Partner ~= u12.Chair and (u12.PartnerMode or v17) == "Improv") then
                local Partner = u12.Partner;
                local PartnerUserId = u12.PartnerUserId;
                local v19;

                if type(Partner) == "string" and (PartnerUserId ~= nil and u12.StandIn ~= true) then
                    v19 = u10(Partner, PartnerUserId) ~= true;
                else
                    v19 = false;
                end;

                if v19 then
                    table.insert(v11, {
                        Partner = true,
                        Slot = v.N,
                        Chair = u12.Partner
                    });
                end;
            end;
        end;
    end;

    return v11;
end;

function v1.Apply(p20, p21) -- Line: 71
    if type(p20) ~= "table" then
        return false;
    end;

    if p20.Partner ~= nil and p20.PartnerMode == nil then
        p20.PartnerMode = p20.Mode or "Written";
    end;

    if p21 then
        if p20.PartnerMode == "Written" and p20.PartnerTakenOver then
            return false;
        end;

        p20.PartnerMode = "Written";
        p20.PartnerTakenOver = true;
    else
        if p20.Mode == "Written" and p20.TakenOver then
            return false;
        end;

        p20.Mode = "Written";
        p20.TakenOver = true;
    end;

    return true;
end;

function v1.Claim(p22, p23, p24, p25, p26) -- Line: 98
    -- upvalues: slotKeys (copy), SoloCast (copy)
    local v27 = 0;

    if type(p22) ~= "table" or (type(p22.Slots) ~= "table" or type(p23) ~= "table") then
        return v27;
    end;

    for _, v in slotKeys(p23) do
        local v28 = p23[v.K];
        local v29 = p22.Slots[v.N];

        if not (SoloCast.IsSealed(v28) or (type(v29) ~= "table" or (v28.StandIn == true or (tonumber(v29.StartBeat) or (-1 / 0)) < (p26 or (-1 / 0)) - 1e-6))) then
            local v30 = v28.Mode or "Written";

            if v28.Chair == p24 and v30 == "Written" then
                v28.UserId = p25;
                v28.Npc = nil;
                v27 = v27 + 1;
            elseif v28.Partner == p24 and (v28.PartnerMode or v30) == "Written" then
                v28.PartnerUserId = p25;
                v28.PartnerNpc = nil;
                v27 = v27 + 1;
            end;
        end;
    end;

    return v27;
end;

function v1.Key(p31) -- Line: 125
    local v32 = {};

    if type(p31) == "table" then
        for i, v in p31 do
            if type(v) == "table" then
                local string_format = string.format;
                local v33 = tostring(i);
                local v34 = tostring(v.Mode or "Written");
                local v35 = tostring(v.PartnerMode or "");
                local v36 = tostring(v.Chair or "");
                local v37 = tostring(v.Partner or "");
                local v38 = tostring(v.Format or "");
                table.insert(v32, string_format("%s:%s/%s/%s/%s/%s/%s", v33, v34, v35, v36, v37, v38, v.Sealed == true and "S" or ""));
            end;
        end;
    end;

    table.sort(v32);

    return table.concat(v32, ";");
end;

local function sameEvent(p39, p40) -- Line: 139
    local v41;

    if type(p39) == "table" and (type(p40) == "table" and (math.abs((p39.b or 0) - (p40.b or 0)) < 1e-6 and (math.abs((p39.d or 0) - (p40.d or 0)) < 1e-6 and (p39.p == p40.p and (p39.h == p40.h and (p39.v or 0) == (p40.v or 0)))))) then
        v41 = p39.x == p40.x;
    else
        v41 = false;
    end;

    return v41;
end;

function v1.ChangedChairs(p42, p43) -- Line: 146
    -- upvalues: sameEvent (copy)
    local v44 = {};

    if p42 then
        p42 = p42.Parts;
    end;

    if p43 then
        p43 = p43.Parts;
    end;

    if type(p42) ~= "table" or type(p43) ~= "table" then
        return v44;
    end;

    for i, v in p43 do
        local v45 = p42[i];
        local v46 = (type(v45) ~= "table" or v45.Instrument ~= v.Instrument) and true or #v45.Events ~= #v.Events;
        local v47;

        if v46 then
            v47 = i;
        else
            v47 = i;

            for i2, v2 in v.Events do
                if not sameEvent(v45.Events[i2], v2) then
                    v46 = true;
                    break;
                end;
            end;
        end;

        if v46 then
            table.insert(v44, v47);
        end;
    end;

    table.sort(v44);

    return v44;
end;

function v1.ResumeIndex(p48, p49, p50, p51) -- Line: 174
    local v52 = tonumber(p51) or (-1 / 0);
    local v53;

    if type(p48) == "table" and (type(p49) == "number" and p49 > 1) then
        v53 = p48[p49 - 1] or nil;
    else
        v53 = nil;
    end;

    local v54 = (type(v53) ~= "table" or type(v53.b) ~= "number") and (-1 / 0) or v53.b;
    local v55 = 1;

    while v55 <= #p50 and (p50[v55].b < v52 - 1e-6 or p50[v55].b <= v54 + 1e-6) do
        v55 = v55 + 1;
    end;

    return v55;
end;

return v1;