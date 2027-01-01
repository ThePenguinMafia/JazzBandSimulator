-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = { "C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B" };
local u3 = { "C", "Db", "D", "Eb", "E", "F", "Gb", "G", "Ab", "A", "Bb", "B" };
local u4 = {
    C = 0,
    D = 2,
    E = 4,
    F = 5,
    G = 7,
    A = 9,
    B = 11
};
local u5 = {
    F = true,
    Bb = true,
    Eb = true,
    Ab = true,
    Db = true,
    Gb = true,
    Cm = true,
    Fm = true,
    Bbm = true,
    Ebm = true,
    Gm = true,
    Dm = true
};

function u1.Pc(p6: string) -- Line: 13
    -- upvalues: u4 (copy)
    local v7 = u4[string.sub(p6, 1, 1)];
    assert(v7, "Bad note name " .. p6);
    local string_sub_ret = string.sub(p6, 2);

    for i = 1, #string_sub_ret do
        local string_sub_ret2 = string.sub(string_sub_ret, i, i);
        local v8;

        if string_sub_ret2 == "#" then
            v7 = v7 + 1;
            v8 = i;
        else
            if string_sub_ret2 ~= "b" then
                break;
            end;

            v7 = v7 - 1;
            v8 = i;
        end;
    end;

    return v7 % 12;
end;

function u1.NameLength(p9: string) -- Line: 32
    local v10 = 1;

    while v10 < #p9 do
        local string_sub_ret = string.sub(p9, v10 + 1, v10 + 1);

        if string_sub_ret ~= "#" and string_sub_ret ~= "b" then
            break;
        end;

        v10 = v10 + 1;
    end;

    return v10;
end;

function u1.Name(p11: number, p12: boolean?) -- Line: 45
    -- upvalues: u3 (copy), u2 (copy)
    local v13 = p11 % 12;

    if p12 then
        return u3[v13 + 1];
    end;

    return u2[v13 + 1];
end;

function u1.MidiName(p14: number, p15: boolean?) -- Line: 50
    -- upvalues: u1 (copy)
    local v16 = math.floor(p14 / 12) - 1;

    return u1.Name(p14 % 12, p15) .. tostring(v16);
end;

function u1.PrefersFlats(p17: string) -- Line: 55
    -- upvalues: u5 (copy)
    return u5[p17] == true and true or string.find(p17, "b") ~= nil;
end;

function u1.Nearest(p18: number, p19: number) -- Line: 60
    local v20 = p19 - (p19 - p18) % 12;

    if p19 - v20 > 6 then
        v20 = v20 + 12;
    end;

    return v20;
end;

return u1;