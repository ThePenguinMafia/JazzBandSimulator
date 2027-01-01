-- Decompiled with Potassium's decompiler.

local u5 = {
    Mix = function(p1, p2) -- Line: 17, Name: mix
        return (p1 * 31 + p2) % 2147483647;
    end,

    StrHash = function(p3) -- Line: 23, Name: strHash
        if type(p3) ~= "string" then
            return 0;
        end;

        local v4 = 7;

        for i = 1, #p3 do
            local string_byte_ret = string.byte(p3, i);
            v4 = (v4 * 31 + string_byte_ret) % 2147483647;
            local _ = i;
        end;

        return v4;
    end
};

local function num(p6, p7) -- Line: 35
    return type(p6) ~= "number" and 0 or math.round(p6 * p7);
end;

local function flags(p8) -- Line: 42
    local v9 = 0;

    if p8.solo == true then
        v9 = v9 + 1;
    end;

    if p8.acc == true then
        v9 = v9 + 2;
    end;

    if p8.leg == true then
        v9 = v9 + 4;
    end;

    if p8.ci == true then
        v9 = v9 + 8;
    end;

    if p8.bg == true then
        v9 = v9 + 16;
    end;

    if p8.comp == true then
        v9 = v9 + 32;
    end;

    return v9;
end;

function u5.PartSum(p10, p11, p12, p13) -- Line: 66
    local v14;

    if type(p10) == "string" then
        v14 = 7;

        for i = 1, #p10 do
            local string_byte_ret = string.byte(p10, i);
            v14 = (v14 * 31 + string_byte_ret) % 2147483647;
            local _ = i;
        end;
    else
        v14 = 0;
    end;

    local v15;

    if type(p11) == "string" then
        v15 = 7;

        for i = 1, #p11 do
            local string_byte_ret = string.byte(p11, i);
            v15 = (v15 * 31 + string_byte_ret) % 2147483647;
            local _ = i;
        end;
    else
        v15 = 0;
    end;

    local v16 = (v14 * 31 + v15) % 2147483647;

    for _, v in p12 or {} do
        local b = v.b;
        local v17 = type(b) ~= "number" and 0 or math.round(b * 960);
        local d = v.d;
        local v18 = type(d) ~= "number" and 0 or math.round(d * 960);
        local v19, v20;

        if type(v.p) == "number" then
            v19 = v.p + 1000;
            v20 = v;
        else
            local h = v.h;

            if type(h) == "string" then
                v20 = v;
                v19 = 7;

                for i = 1, #h do
                    local string_byte_ret = string.byte(h, i);
                    v19 = (v19 * 31 + string_byte_ret) % 2147483647;
                    local _ = i;
                end;
            else
                v20 = v;
                v19 = 0;
            end;
        end;

        local v2 = v20.v;
        local v21 = type(v2) ~= "number" and 0 or math.round(v2 * 1000);
        local v22 = 0;

        if v20.solo == true then
            v22 = v22 + 1;
        end;

        if v20.acc == true then
            v22 = v22 + 2;
        end;

        if v20.leg == true then
            v22 = v22 + 4;
        end;

        if v20.ci == true then
            v22 = v22 + 8;
        end;

        if v20.bg == true then
            v22 = v22 + 16;
        end;

        if v20.comp == true then
            v22 = v22 + 32;
        end;

        local v23 = type(v20.i) ~= "number" and 0 or v20.i;
        v16 = ((((((v16 * 31 + v17) % 2147483647 * 31 + v18) % 2147483647 * 31 + v19) % 2147483647 * 31 + v21) % 2147483647 * 31 + v22) % 2147483647 * 31 + v23) % 2147483647;

        if p13 then
            local x = v20.x;
            local v24;

            if type(x) == "string" then
                v24 = 7;

                for i = 1, #x do
                    local string_byte_ret = string.byte(x, i);
                    v24 = (v24 * 31 + string_byte_ret) % 2147483647;
                    local _ = i;
                end;
            else
                v24 = 0;
            end;

            local xp = v20.xp;
            local v25 = type(xp) ~= "number" and 0 or math.round(xp * 100);
            local xa = v20.xa;
            local v26;

            if type(xa) == "string" then
                v26 = 7;

                for i = 1, #xa do
                    local string_byte_ret = string.byte(xa, i);
                    v26 = (v26 * 31 + string_byte_ret) % 2147483647;
                    local _ = i;
                end;
            else
                v26 = 0;
            end;

            local gl = v20.gl;
            local v27 = type(gl) ~= "number" and 0 or math.round(gl * 100);
            v16 = ((((v16 * 31 + v24) % 2147483647 * 31 + v25) % 2147483647 * 31 + v26) % 2147483647 * 31 + v27) % 2147483647;
        end;
    end;

    return v16;
end;

local function sortedKeys(p28) -- Line: 85
    local v29 = {};

    for i in p28 or {} do
        if type(i) == "string" then
            table.insert(v29, i);
        end;
    end;

    table.sort(v29);

    return v29;
end;

function u5.Chairs(p30, p31) -- Line: 97
    -- upvalues: sortedKeys (copy), u5 (copy)
    local v32 = {};

    for _, v in { p30.Parts, p30.Backing } do
        local v33 = v;

        for _, v2 in sortedKeys(v) do
            local v34 = v33[v2];
            v32[v2] = u5.PartSum(v2, v34.Instrument, v34.Events, p31);
        end;
    end;

    return v32;
end;

function u5.Checksum(p35, p36) -- Line: 109
    -- upvalues: sortedKeys (copy), u5 (copy)
    local v37 = 0;

    for _, v in { p35.Parts, p35.Backing } do
        local v38 = v;

        for _, v2 in sortedKeys(v) do
            local v39 = v38[v2];
            local v40 = u5.PartSum(v2, v39.Instrument, v39.Events, p36);
            v37 = (v37 * 31 + v40) % 2147483647;
        end;
    end;

    local SecPerBeat = p35.SecPerBeat;
    local v41 = type(SecPerBeat) ~= "number" and 0 or math.round(SecPerBeat * 1000000);
    local TotalBeats = p35.TotalBeats;
    local v42 = type(TotalBeats) ~= "number" and 0 or math.round(TotalBeats * 960);

    return ((v37 * 31 + v41) % 2147483647 * 31 + v42) % 2147483647;
end;

function u5.SlotSum(p43) -- Line: 125
    local v44 = 0;

    for _, v in p43.Slots or {} do
        local StartBeat = v.StartBeat;
        local v45 = type(StartBeat) ~= "number" and 0 or math.round(StartBeat * 960);
        local EndBeat = v.EndBeat;
        local v46 = type(EndBeat) ~= "number" and 0 or math.round(EndBeat * 960);
        v44 = ((v44 * 31 + v45) % 2147483647 * 31 + v46) % 2147483647;

        for _, v2 in v.Original and v.Original.Turns or {} do
            local StartBeat2 = v2.StartBeat;
            local v47 = type(StartBeat2) ~= "number" and 0 or math.round(StartBeat2 * 960);
            local EndBeat2 = v2.EndBeat;
            local v48 = type(EndBeat2) ~= "number" and 0 or math.round(EndBeat2 * 960);
            v44 = ((v44 * 31 + v47) % 2147483647 * 31 + v48) % 2147483647;

            for _, v3 in v2.Chairs or {} do
                local v49;

                if type(v3) == "string" then
                    local v50 = v3;
                    v49 = 7;

                    for i = 1, #v3 do
                        local string_byte_ret = string.byte(v50, i);
                        v49 = (v49 * 31 + string_byte_ret) % 2147483647;
                        local _ = i;
                    end;
                else
                    v49 = 0;
                end;

                v44 = (v44 * 31 + v49) % 2147483647;
            end;
        end;
    end;

    return v44;
end;

return u5;