-- Decompiled with Potassium's decompiler.

local AssetService = game:GetService("AssetService");
local u1 = {
    Pieces = {
        GoldenRose = { {
                Name = "Rose",
                Mesh = "rbxassetid://79250669156405",
                Size = Vector3.new(2.0296, 2.6876, 1.2495),
                At = Vector3.new(0, 0, 0),
                Pivot = Vector3.new(0, 0, 0)
            } },
        CashStack = { {
                Name = "Stack",
                Mesh = "rbxassetid://98635893894658",
                Size = Vector3.new(1.6949, 0.5227, 0.7911),
                At = Vector3.new(-0.0015, 0.0328, -0.002),
                Pivot = Vector3.new(0, 0, 0)
            }, {
                Name = "BandA",
                Mesh = "rbxassetid://117142123179329",
                Size = Vector3.new(0.3, 0.5026, 0.391),
                At = Vector3.new(0, -0.0001, -0.1955),
                Pivot = Vector3.new(0, -0.0001, -0.1955)
            }, {
                Name = "BandB",
                Mesh = "rbxassetid://98501896193213",
                Size = Vector3.new(0.3, 0.5026, 0.391),
                At = Vector3.new(0, -0.0001, 0.1955),
                Pivot = Vector3.new(0, -0.0001, 0.1955)
            }, {
                Name = "Bill",
                Mesh = "rbxassetid://92796165813802",
                Size = Vector3.new(1.2607, 0.1876, 0.566),
                At = Vector3.new(0, -0.0089, 0),
                Pivot = Vector3.new(0, 0, 0),
                Loose = true
            } },
        GoldenStar = { {
                Name = "Star",
                Mesh = "rbxassetid://74926163265491",
                Size = Vector3.new(1.3786, 1.3191, 0.49),
                At = Vector3.new(0, 0.0652, -0.04),
                Pivot = Vector3.new(0, 0, 0)
            } },
        ConfettiBomb = { {
                Name = "Body",
                Mesh = "rbxassetid://94249069807067",
                Size = Vector3.new(1, 0.8307, 1.0895),
                At = Vector3.new(0, -0.2096, 0.014),
                Pivot = Vector3.new(0, 0, 0)
            }, {
                Name = "Lid",
                Mesh = "rbxassetid://134292094704947",
                Size = Vector3.new(1, 0.622, 1.1078),
                At = Vector3.new(0, 0.347, 0.0009),
                Pivot = Vector3.new(0, 0.132, 0.515)
            }, {
                Name = "Flat",
                Mesh = "rbxassetid://106259415156041",
                Size = Vector3.new(0.2087, 0.0489, 0.13),
                At = Vector3.new(0, -0.0013, 0),
                Pivot = Vector3.new(0, 0, 0),
                Loose = true
            }, {
                Name = "Curl",
                Mesh = "rbxassetid://73696054156065",
                Size = Vector3.new(0.3, 0.1362, 0.1374),
                At = Vector3.new(0, -0.0041, 0.0031),
                Pivot = Vector3.new(0, 0, 0),
                Loose = true
            } },
        BananaPeel = { {
                Name = "Core",
                Mesh = "rbxassetid://112372385331710",
                Size = Vector3.new(0.5384, 0.6789, 0.5219),
                At = Vector3.new(0.0018, 0.7834, -0.0007),
                Pivot = Vector3.new(0, 0, 0)
            }, {
                Name = "PeelA",
                Mesh = "rbxassetid://81493037142927",
                Size = Vector3.new(0.8931, 0.6281, 0.4732),
                At = Vector3.new(-0.5118, 0.3154, -0.1422),
                Pivot = Vector3.new(-0.2046, 0.5466, -0.0664)
            }, {
                Name = "PeelB",
                Mesh = "rbxassetid://78305174135365",
                Size = Vector3.new(0.5162, 0.5935, 0.8392),
                At = Vector3.new(-0.189, 0.2982, 0.467),
                Pivot = Vector3.new(-0.0911, 0.5441, 0.1949)
            }, {
                Name = "PeelC",
                Mesh = "rbxassetid://82005171023723",
                Size = Vector3.new(0.9466, 0.6299, 0.4009),
                At = Vector3.new(0.5486, 0.3148, 0.0793),
                Pivot = Vector3.new(0.2085, 0.5466, 0.052)
            }, {
                Name = "PeelD",
                Mesh = "rbxassetid://126075810897423",
                Size = Vector3.new(0.4526, 0.5911, 0.6936),
                At = Vector3.new(0.1193, 0.2967, -0.4134),
                Pivot = Vector3.new(0.0658, 0.5436, -0.2028)
            } },
        FoldingChair = { {
                Name = "Frame",
                Mesh = "rbxassetid://78889062821973",
                Size = Vector3.new(1.14, 1.9916, 0.8681),
                At = Vector3.new(0, 0.9958, -0.0568),
                Pivot = Vector3.new(0, 0, 0)
            }, {
                Name = "Rear",
                Mesh = "rbxassetid://70916371094196",
                Size = Vector3.new(0.8833, 0.7616, 0.527),
                At = Vector3.new(0, 0.3808, 0.145),
                Pivot = Vector3.new(0, 0.715, -0.0713)
            }, {
                Name = "Seat",
                Mesh = "rbxassetid://76614468977382",
                Size = Vector3.new(0.83, 0.1633, 0.7676),
                At = Vector3.new(0, 0.9308, -0.1627),
                Pivot = Vector3.new(0, 0.9, 0.019)
            } },
        FlipFlop = { {
                Name = "Heel",
                Mesh = "rbxassetid://98026508927052",
                Size = Vector3.new(1.035, 0.2919, 0.652),
                At = Vector3.new(0.3575, 0.116, 0.008),
                Pivot = Vector3.new(-0.16, 0.1, 0)
            }, {
                Name = "Toe",
                Mesh = "rbxassetid://111003015437137",
                Size = Vector3.new(0.7635, 0.3638, 0.7002),
                At = Vector3.new(-0.4933, 0.1519, -0.006),
                Pivot = Vector3.new(-0.16, 0.1, 0)
            }, {
                Name = "Strap",
                Mesh = "rbxassetid://75158664571446",
                Size = Vector3.new(0.5782, 0.422, 0.5037),
                At = Vector3.new(-0.3178, 0.2828, 0.0139),
                Pivot = Vector3.new(-0.55, 0.1964, 0)
            } },
        Brick = { {
                Name = "Brick",
                Mesh = "rbxassetid://99611047052226",
                Size = Vector3.new(1.5168, 0.516, 0.756),
                At = Vector3.new(-0.0004, 0, 0),
                Pivot = Vector3.new(0, 0, 0)
            } }
    },
    Angles = {
        ConfettiBomb = {
            LidOpen = 112
        },
        BananaPeel = {
            PeelA = -18,
            PeelB = 65,
            PeelC = 166,
            PeelD = 252
        },
        FoldingChair = {
            FoldRear = -46,
            FoldSeat = -101
        }
    }
};
local Color3_new_ret = Color3.new(1, 1, 1);
local u2 = {};
local u3 = {
    GoldenRose = Color3_new_ret,
    GoldenStar = Color3.fromRGB(250, 210, 145)
};
local u4 = {
    FoldingChair = Color3.fromRGB(150, 152, 160),
    Brick = Color3.fromRGB(172, 148, 140)
};

local function copyOf(p5: string, p6: table) -- Line: 84
    -- upvalues: u2 (copy), u3 (copy), u4 (copy)
    local v7 = u2[p6.Mesh]:Clone();

    if u3[p5] then
        local v8 = u3[p5];
        v7.Material = Enum.Material.Metal;
        v7.Color = v8;
    elseif u4[p5] then
        v7.Color = u4[p5];
    end;

    v7.Name = p6.Name;

    return v7;
end;

local u9 = false;

local function load(u10: table) -- Line: 96
    -- upvalues: u2 (copy), AssetService (copy), Color3_new_ret (copy)
    if u2[u10.Mesh] then
        return true;
    end;

    if u10.Mesh == "" then
        return false;
    end;

    local success, result = pcall(function() -- Line: 103
        -- upvalues: AssetService (ref), u10 (copy)
        return AssetService:CreateMeshPartAsync(Content.fromUri(u10.Mesh), {
            CollisionFidelity = Enum.CollisionFidelity.Box
        });
    end);

    if not (success and result) then
        return false;
    end;

    result.Anchored = true;
    result.CanCollide = false;
    result.CanQuery = false;
    result.CanTouch = false;
    result.CastShadow = false;
    result.Material = Enum.Material.SmoothPlastic;
    result.Color = Color3_new_ret;
    pcall(function() -- Line: 113
        -- upvalues: result (copy)
        result.AudioCanCollide = false;
    end);
    u2[u10.Mesh] = result;

    return true;
end;

function u1.Preload() -- Line: 121
    -- upvalues: u9 (ref), u1 (copy), load (copy)
    if u9 then
        return;
    end;

    u9 = true;
    task.spawn(function() -- Line: 126
        -- upvalues: u1 (ref), load (ref)
        for i = 1, 3 do
            local u11 = 0;
            local u12 = false;

            for _, v in u1.Pieces do
                for _, v2 in v do
                    u11 = u11 + 1;
                    task.spawn(function() -- Line: 133
                        -- upvalues: u12 (ref), load (ref), v2 (copy), u11 (ref)
                        u12 = not load(v2) or u12;
                        u11 = u11 - 1;
                    end);
                end;
            end;

            while u11 > 0 do
                task.wait(0.1);
            end;

            if not u12 then
                return;
            end;

            task.wait(i * 4);
        end;
    end);
end;

function u1.Ready(p13: string) -- Line: 150
    -- upvalues: u1 (copy), u2 (copy)
    local v14 = u1.Pieces[p13];

    if not v14 or #v14 == 0 then
        return false;
    end;

    for _, v in v14 do
        if not u2[v.Mesh] then
            return false;
        end;
    end;

    return true;
end;

function u1.Build(p15: string) -- Line: 164
    -- upvalues: u1 (copy), u2 (copy), u3 (copy), u4 (copy)
    u1.Preload();

    if not u1.Ready(p15) then
        return nil;
    end;

    local Model = Instance.new("Model");
    Model.Name = p15;
    local u16 = {};
    local u17 = {};

    for _, v in u1.Pieces[p15] do
        if not v.Loose then
            local v18 = u2[v.Mesh]:Clone();

            if u3[p15] then
                local v19 = u3[p15];
                v18.Material = Enum.Material.Metal;
                v18.Color = v19;
            elseif u4[p15] then
                v18.Color = u4[p15];
            end;

            v18.Name = v.Name;
            v18.Size = v.Size;
            v18.Parent = Model;
            u16[v.Name] = v18;
            table.insert(u17, v);
        end;
    end;

    local u20 = Vector3.new(1, 1, 1);

    local function pose(p21, p22: table?, p23: vector?) -- Line: 183
        -- upvalues: u20 (ref), u17 (copy), u16 (copy)
        local v24 = p23 or Vector3.new(1, 1, 1);
        local v25 = v24 ~= u20;
        u20 = v24;

        for _, v in u17 do
            local v26 = u16[v.Name];
            local v27 = p22 and p22[v.Name] or CFrame.identity;

            if v25 then
                v26.Size = v.Size * v24;
            end;

            v26.CFrame = p21 * CFrame.new(v.Pivot * v24) * v27 * CFrame.new((v.At - v.Pivot) * v24);
        end;
    end;

    pose(CFrame.identity);

    return {
        Model = Model,
        Parts = u16,
        Pose = pose
    };
end;

function u1.Bit(p28: string, p29: string, p30: number) -- Line: 203
    -- upvalues: u1 (copy), u2 (copy), u3 (copy), u4 (copy)
    for _, v in u1.Pieces[p28] or {} do
        if v.Name == p29 then
            if not u2[v.Mesh] then
                return nil;
            end;

            local v31 = u2[v.Mesh]:Clone();

            if u3[p28] then
                local v32 = u3[p28];
                v31.Material = Enum.Material.Metal;
                v31.Color = v32;
            elseif u4[p28] then
                v31.Color = u4[p28];
            end;

            v31.Name = v.Name;
            v31.Size = v.Size * p30;

            return v31;
        end;
    end;

    return nil;
end;

return u1;