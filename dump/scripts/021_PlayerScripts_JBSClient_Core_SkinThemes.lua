-- Decompiled with Potassium's decompiler.

local Color3_fromRGB = Color3.fromRGB;
local Enum_Material = Enum.Material;
local v1 = {};
local u4 = {
    Diamond = {
        Seconds = 5,
        Reflect = 0.25,
        Sign = "Gem",
        Shards = true,
        Tube = {
            Color3_fromRGB(30, 92, 255),
            Color3_fromRGB(134, 158, 255),
            Color3_fromRGB(30, 92, 255),
            Color3_fromRGB(76, 120, 255)
        },
        Gloss = {
            Color3_fromRGB(8, 66, 196),
            Color3_fromRGB(40, 104, 240),
            Color3_fromRGB(24, 48, 194),
            Color3_fromRGB(40, 104, 240)
        },
        Chrome = {
            Color3_fromRGB(24, 104, 244),
            Color3_fromRGB(104, 160, 255),
            Color3_fromRGB(40, 76, 240),
            Color3_fromRGB(104, 160, 255)
        },
        Velvet = Color3_fromRGB(40, 96, 170),
        Panel = (function(...) -- Line: 10, Name: seq
            local v2 = { ... };
            local v3 = {};

            for i, v in v2 do
                v3[i] = ColorSequenceKeypoint.new((i - 1) / (#v2 - 1), v);
            end;

            return ColorSequence.new(v3);
        end)(Color3_fromRGB(16, 52, 130), Color3_fromRGB(84, 138, 240), Color3_fromRGB(36, 84, 206), Color3_fromRGB(16, 52, 130)),
        Night = Color3_fromRGB(14, 40, 84),
        GlossMaterial = Enum_Material.SmoothPlastic,
        ChromeMaterial = Enum_Material.SmoothPlastic,
        Light = { Color3_fromRGB(110, 190, 255), 0.9, 8 },
        Spark = {
            Rate = 10,
            Life = 1.1,
            Size = 0.22,
            Rise = 0.1,
            Color = Color3_fromRGB(225, 245, 255)
        }
    }
};

function v1.Of(p5) -- Line: 36
    -- upvalues: u4 (copy)
    return u4[type(p5) == "table" and (p5.Theme or "Diamond") or "Diamond"] or u4.Diamond;
end;

local u6 = {
    Gem = { { -1, 0.35, -0.55, 0.85, 0.13 }, { -0.55, 0.85, 0.55, 0.85, 0.13 }, { 0.55, 0.85, 1, 0.35, 0.13 }, { 1, 0.35, 0, -0.95, 0.13 }, { 0, -0.95, -1, 0.35, 0.13 }, { -1, 0.35, 1, 0.35, 0.1 }, { -0.36, 0.35, 0, -0.95, 0.09 }, { 0.36, 0.35, 0, -0.95, 0.09 }, { -0.36, 0.35, 0, 0.85, 0.09 }, { 0.36, 0.35, 0, 0.85, 0.09 } }
};

function v1.Sign(p7, p8, p9) -- Line: 50
    -- upvalues: u6 (copy)
    local v10 = {};

    for _, v in u6[p7.Sign] do
        local v11 = (v[3] - v[1]) * p8;
        local v12 = (v[4] - v[2]) * p8;
        local v13 = {};
        local v14 = math.sqrt(v11 * v11 + v12 * v12) + v[5] * p8 * 0.5;
        v13[1], v13[2] = Vector3.new(v14, v[5] * p8, p9), CFrame.new((v[1] + v[3]) / 2 * p8, (v[2] + v[4]) / 2 * p8, 0) * CFrame.Angles(0, 0, (math.atan2(v12, v11)));
        table.insert(v10, v13);
    end;

    return v10;
end;

return v1;