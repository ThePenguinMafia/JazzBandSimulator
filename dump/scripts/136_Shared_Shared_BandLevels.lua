-- Decompiled with Potassium's decompiler.

local Config = require(script.Parent.Config);
local u9 = {
    Stage = function(p1, p2, p3, p4) -- Line: 21, Name: Stage
        -- upvalues: Config (copy)
        local v5;

        if p1 == "DRUMS" and (not p3 or p4) then
            v5 = Config.Audio.DrumLift;
        else
            v5 = nil;
        end;

        if type(v5) ~= "number" then
            return 1;
        end;

        local v6 = type(p2) ~= "number" and 1 or math.max(1, p2);

        if v5 > 1 then
            return math.max(1, v5 / v6);
        end;

        return math.max(0, v5);
    end,

    Inst = function(p7) -- Line: 31, Name: Inst
        -- upvalues: Config (copy)
        local InstTrim = Config.Audio.InstTrim;
        local v8;

        if type(InstTrim) == "table" and p7 ~= nil then
            v8 = InstTrim[p7];
        else
            v8 = nil;
        end;

        return type(v8) ~= "number" and 1 or math.clamp(v8, 0, 4);
    end
};

function u9.TrimGains(...) -- Line: 38
    -- upvalues: Config (copy), u9 (copy)
    for i in Config.Audio.InstTrim or {} do
        local v10 = i;

        for _, v in { ... } do
            v[v10] = (v[v10] or 1) * u9.Inst(v10);
        end;
    end;
end;

function u9.OtherMistake(p11, p12) -- Line: 48
    -- upvalues: Config (copy)
    local OtherMistakeLift = Config.Audio.OtherMistakeLift;

    return (type(OtherMistakeLift) ~= "number" or (p12 == nil or p11 ~= "phone" and p11 ~= "console")) and 1 or math.max(0, OtherMistakeLift);
end;

return u9;