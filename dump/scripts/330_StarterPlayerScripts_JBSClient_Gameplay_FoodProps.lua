-- Decompiled with Potassium's decompiler.

local v1 = {};
local CFrame_Angles = CFrame.Angles;
local math_rad = math.rad;
local u2 = CFrame_Angles(0, 0, 1.5707963267948966);
local SmoothPlastic = Enum.Material.SmoothPlastic;
local Metal = Enum.Material.Metal;

local function hex(p3, p4) -- Line: 21
    local success, result = pcall(Color3.fromHex, p3 or "");

    return success and result and result or (p4 or Color3.new(0.2, 0.2, 0.2));
end;

local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local success, result = pcall(Color3.fromHex, "#FFF4E0");
local u5 = success and result and result or Color3.new(0.2, 0.2, 0.2);
local success2, result2 = pcall(Color3.fromHex, "#C9A45C");
local u6 = success2 and result2 and result2 or Color3.new(0.2, 0.2, 0.2);
local success3, result3 = pcall(Color3.fromHex, "#D5D8DD");
local u7 = success3 and result3 and result3 or Color3.new(0.2, 0.2, 0.2);
local success4, result4 = pcall(Color3.fromHex, "#581C2B");
local u8 = success4 and result4 and result4 or Color3.new(0.2, 0.2, 0.2);

local function add(p9, p10, p11, p12, p13, p14, p15, p16) -- Line: 31
    -- upvalues: SmoothPlastic (copy)
    local Instance_new_ret = Instance.new(p10);
    Instance_new_ret.Name = p11;
    Instance_new_ret.Size = p12;
    Instance_new_ret.Color = p14;
    Instance_new_ret.Material = p15 or SmoothPlastic;
    Instance_new_ret.Transparency = p16 or 0;
    Instance_new_ret.Anchored = false;
    Instance_new_ret.CanCollide = false;
    Instance_new_ret.CanQuery = false;
    Instance_new_ret.CanTouch = false;
    Instance_new_ret.Massless = true;
    Instance_new_ret.CastShadow = false;

    if Instance_new_ret:IsA("Part") then
        Instance_new_ret.TopSurface = Enum.SurfaceType.Smooth;
        Instance_new_ret.BottomSurface = Enum.SurfaceType.Smooth;
    end;

    Instance_new_ret.Parent = p9.M;
    table.insert(p9.P, { Instance_new_ret, p13 });

    return Instance_new_ret;
end;

local function box(p17, p18, p19, p20, p21, p22, p23) -- Line: 52
    -- upvalues: add (copy)
    return add(p17, "Part", p18, p19, p20, p21, p22, p23);
end;

local function cyl(p24, p25, p26, p27, p28, p29, p30, p31) -- Line: 56
    -- upvalues: add (copy), u2 (copy)
    local v32 = add(p24, "Part", p25, Vector3.new(p26, p27, p27), p28 * u2, p29, p30, p31);
    v32.Shape = Enum.PartType.Cylinder;

    return v32;
end;

local function stand(p33, p34, p35, p36, p37, p38, p39, p40, p41, p42) -- Line: 62
    -- upvalues: add (copy), u2 (copy)
    local CFrame_new_ret = CFrame.new(p41 or 0, p35 + p36 / 2, p42 or 0);
    local v43 = add(p33, "Part", p34, Vector3.new(p36, p37, p37), CFrame_new_ret * u2, p38, p39, p40);
    v43.Shape = Enum.PartType.Cylinder;

    return v43;
end;

local function ball(p44, p45, p46, p47, p48, p49, p50, p51, p52) -- Line: 65
    -- upvalues: add (copy)
    local v53 = add(p44, "Part", p45, Vector3.new(p46, p46, p46), CFrame.new(p47, p48, p49), p50, p51, p52);
    v53.Shape = Enum.PartType.Ball;

    return v53;
end;

local function egg(p54, p55, p56, p57, p58, p59, p60) -- Line: 71
    -- upvalues: add (copy)
    local v61 = add(p54, "Part", p55, p56, p57, p58, p59, p60);
    local SpecialMesh = Instance.new("SpecialMesh");
    SpecialMesh.MeshType = Enum.MeshType.Sphere;
    SpecialMesh.Parent = v61;

    return v61;
end;

local function rod(p62, p63, p64, p65, p66, p67, p68, p69) -- Line: 79
    -- upvalues: CFrame_Angles (copy), add (copy)
    local v70 = p65 - p64;
    local v71 = math.abs(v70.Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    local v72 = CFrame.lookAt((p64 + p65) / 2, p65, v71) * CFrame_Angles(0, 1.5707963267948966, 0);
    local v73 = add(p62, "Part", p63, Vector3.new(v70.Magnitude, p66, p66), v72, p67, p68, p69);
    v73.Shape = Enum.PartType.Cylinder;

    return v73;
end;

local function plate(p74, p75, p76) -- Line: 90
    -- upvalues: add (copy), u2 (copy), u6 (copy), Metal (copy), Color3_new_ret2 (copy), rod (copy), u7 (copy)
    add(p74, "Part", "Plate", Vector3.new(0.03, 0.62, 0.62), CFrame.new(0, -0.005000000000000001, 0) * u2, p75, nil, nil).Shape = Enum.PartType.Cylinder;
    add(p74, "Part", "PlateRim", Vector3.new(0.022, 0.84, 0.84), CFrame.new(0, 0.011, 0) * u2, p75, nil, nil).Shape = Enum.PartType.Cylinder;
    add(p74, "Part", "PlateLine", Vector3.new(0.022, 0.78, 0.78), CFrame.new(0, 0.033, 0) * u2, u6, Metal, nil).Shape = Enum.PartType.Cylinder;
    local v77, v78, v79, v80, v81 = p75:Lerp(Color3_new_ret2, 0.05);
    add(p74, "Part", "PlateWell", Vector3.new(0.036, 0.72, 0.72), CFrame.new(v80 or 0, 0.048, v81 or 0) * u2, v77, v78, v79).Shape = Enum.PartType.Cylinder;

    if p76 ~= false then
        rod(p74, "Fork", Vector3.new(0.32, 0.075, 0.28), Vector3.new(0.32, 0.075, -0.06), 0.03, u7, Metal);
        add(p74, "Part", "ForkHead", Vector3.new(0.09, 0.026, 0.07), CFrame.new(0.32, 0.077, -0.09), u7, Metal, nil);

        for _, v in { -0.033, 0, 0.033 } do
            add(p74, "Part", "Tine", Vector3.new(0.016, 0.024, 0.1), CFrame.new(0.32 + v, 0.077, -0.17), u7, Metal, nil);
        end;
    end;
end;

local function layer(p82, p83, p84, p85, p86, p87) -- Line: 107
    -- upvalues: add (copy), SmoothPlastic (copy)
    local v88 = p87 or 0;

    for _, v in { -1, 1 } do
        local v89 = 0.2 + v88;
        local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(v * v89 / 2, p84 + p85 / 2, 0), Vector3.new(0, v, 0), Vector3.new(0, 0, -1), (Vector3.new(-v, 0, 0)));
        add(p82, "WedgePart", p83, Vector3.new(p85, 0.5 + v88, v89), CFrame_fromMatrix_ret, p86, SmoothPlastic);
    end;
end;

local u188 = {
    Burger = {
        Grip = 0.08,

        Build = function(p90, p91, p92) -- Line: 121, Name: Build
            -- upvalues: add (copy), u2 (copy), u8 (copy), CFrame_Angles (copy), u5 (copy)
            add(p90, "Part", "Wrap", Vector3.new(0.17, 0.5, 0.5), CFrame.new(0, 0.085, 0) * u2, p91, nil, nil).Shape = Enum.PartType.Cylinder;
            add(p90, "Part", "WrapLine", Vector3.new(0.03, 0.546, 0.546), CFrame.new(0, 0.095, 0) * u2, u8, nil, nil).Shape = Enum.PartType.Cylinder;
            local success5, result5 = pcall(Color3.fromHex, "#C98A45");
            local v93 = success5 and result5 and result5 or Color3.new(0.2, 0.2, 0.2);
            add(p90, "Part", "BunBottom", Vector3.new(0.08, 0.45, 0.45), CFrame.new(0, 0.17, 0) * u2, v93, nil, nil).Shape = Enum.PartType.Cylinder;
            add(p90, "Part", "Patty", Vector3.new(0.08, 0.5, 0.5), CFrame.new(0, 0.24000000000000002, 0) * u2, p92, nil, nil).Shape = Enum.PartType.Cylinder;
            local v94 = CFrame.new(0, 0.288, 0) * CFrame_Angles(0, 0.7853981633974483, 0);
            local success6, result6 = pcall(Color3.fromHex, "#F2B632");
            add(p90, "Part", "Cheese", Vector3.new(0.42, 0.02, 0.42), v94, success6 and result6 and result6 or Color3.new(0.2, 0.2, 0.2), nil, nil);
            local success7, result7 = pcall(Color3.fromHex, "#6FA83C");
            local v95 = success7 and result7 and result7 or Color3.new(0.2, 0.2, 0.2);
            add(p90, "Part", "Lettuce", Vector3.new(0.03, 0.52, 0.52), CFrame.new(0, 0.307, 0) * u2, v95, nil, nil).Shape = Enum.PartType.Cylinder;
            local success8, result8 = pcall(Color3.fromHex, "#C23A2E");
            local v96 = success8 and result8 and result8 or Color3.new(0.2, 0.2, 0.2);
            add(p90, "Part", "Tomato", Vector3.new(0.03, 0.43, 0.43), CFrame.new(0, 0.333, 0) * u2, v96, nil, nil).Shape = Enum.PartType.Cylinder;
            local v97 = add(p90, "Part", "BunTop", Vector3.new(0.48, 0.3, 0.48), CFrame.new(0, 0.36, 0), v93, nil, nil);
            local SpecialMesh = Instance.new("SpecialMesh");
            SpecialMesh.MeshType = Enum.MeshType.Sphere;
            SpecialMesh.Parent = v97;

            for i = 1, 8 do
                local v98 = i * 2.399963;
                local v99 = i * 0.012 + 0.05;
                local CFrame_new = CFrame.new;
                local v100 = math.cos(v98) * v99;
                local math_max_ret = math.max(0, 1 - (v99 / 0.24) ^ 2);
                local v101 = add(p90, "Part", "Seed", Vector3.new(0.03, 0.014, 0.018), CFrame_new(v100, math.sqrt(math_max_ret) * 0.15 + 0.36, math.sin(v98) * v99) * CFrame_Angles(0, v98, 0), u5, nil, nil);
                local SpecialMesh2 = Instance.new("SpecialMesh");
                SpecialMesh2.MeshType = Enum.MeshType.Sphere;
                SpecialMesh2.Parent = v101;
                local _ = i;
            end;
        end
    },
    Fries = {
        Grip = 0.14,

        Build = function(p102, p103, p104) -- Line: 139, Name: Build
            -- upvalues: add (copy), u5 (copy), CFrame_Angles (copy), math_rad (copy), Color3_new_ret (copy)
            add(p102, "Part", "Box", Vector3.new(0.36, 0.32, 0.2), CFrame.new(0, 0.16, 0), p103, nil, nil);
            add(p102, "Part", "BoxBand", Vector3.new(0.406, 0.05, 0.246), CFrame.new(0, 0.2, 0), u5, nil, nil);

            for i = 0, 11 do
                local v105 = i % 6 * 0.056 + -0.14;
                local v106 = i * 5 % 4 * 0.035 + 0.2;
                local Vector3_new_ret = Vector3.new(0.05, v106 + 0.3, 0.05);
                local v107 = CFrame.new(v105, v106 / 2 + 0.2, i < 6 and -0.045 or 0.045) * CFrame_Angles(math_rad(i * 7 % 11 - 5), 0, (math_rad(-v105 * 60)));
                local v108;

                if i % 3 == 0 then
                    v108 = p104:Lerp(Color3_new_ret, 0.2);
                else
                    v108 = p104;
                end;

                add(p102, "Part", "Fry", Vector3_new_ret, v107, v108, nil, nil);
                local _ = i;
            end;
        end
    },
    HotDog = {
        Grip = 0.04,

        Build = function(p109, p110, p111) -- Line: 150, Name: Build
            -- upvalues: add (copy), rod (copy)
            add(p109, "Part", "Tray", Vector3.new(0.74, 0.1, 0.28), CFrame.new(0, 0.05, 0), p110, nil, nil);
            local success5, result5 = pcall(Color3.fromHex, "#D39A55");
            local v112 = success5 and result5 and result5 or Color3.new(0.2, 0.2, 0.2);

            for _, v in { -0.075, 0.075 } do
                rod(p109, "Bun", Vector3.new(-0.3, 0.14, v), Vector3.new(0.3, 0.14, v), 0.15, v112);
                local v113 = v;

                for _, v2 in { -0.3, 0.3 } do
                    add(p109, "Part", "Bun", Vector3.new(0.15, 0.15, 0.15), CFrame.new(v2, 0.14, v113), v112, nil, nil).Shape = Enum.PartType.Ball;
                end;
            end;

            rod(p109, "Sausage", Vector3.new(-0.36, 0.19, 0), Vector3.new(0.36, 0.19, 0), 0.12, p111);

            for _, v in { -0.36, 0.36 } do
                add(p109, "Part", "Sausage", Vector3.new(0.12, 0.12, 0.12), CFrame.new(v, 0.19, 0), p111, nil, nil).Shape = Enum.PartType.Ball;
            end;

            for i = 0, 5 do
                local v114 = i % 2 == 0 and 1 or -1;
                local Vector3_new_ret = Vector3.new(i * 0.1 + -0.3, 0.25, -v114 * 0.03);
                local Vector3_new_ret2 = Vector3.new(i * 0.1 + -0.2, 0.25, v114 * 0.03);
                local success6, result6 = pcall(Color3.fromHex, "#EBB21E");
                rod(p109, "Mustard", Vector3_new_ret, Vector3_new_ret2, 0.028, success6 and result6 and result6 or Color3.new(0.2, 0.2, 0.2));
                local _ = i;
            end;
        end
    },
    GrilledCheese = {
        Grip = -0.06,

        Build = function(p115, p116, p117) -- Line: 169, Name: Build
            -- upvalues: add (copy), u2 (copy), u6 (copy), Metal (copy), Color3_new_ret2 (copy), CFrame_Angles (copy), math_rad (copy), rod (copy)
            add(p115, "Part", "Plate", Vector3.new(0.03, 0.62, 0.62), CFrame.new(0, -0.005000000000000001, 0) * u2, p116, nil, nil).Shape = Enum.PartType.Cylinder;
            add(p115, "Part", "PlateRim", Vector3.new(0.022, 0.84, 0.84), CFrame.new(0, 0.011, 0) * u2, p116, nil, nil).Shape = Enum.PartType.Cylinder;
            add(p115, "Part", "PlateLine", Vector3.new(0.022, 0.78, 0.78), CFrame.new(0, 0.033, 0) * u2, u6, Metal, nil).Shape = Enum.PartType.Cylinder;
            local v118, v119, v120, v121, v122 = p116:Lerp(Color3_new_ret2, 0.05);
            add(p115, "Part", "PlateWell", Vector3.new(0.036, 0.72, 0.72), CFrame.new(v121 or 0, 0.048, v122 or 0) * u2, v118, v119, v120).Shape = Enum.PartType.Cylinder;

            for i, v in { CFrame.new(-0.1, 0.055, 0.03) * CFrame_Angles(0, 0.3141592653589793, 0), CFrame.new(0.13, 0.12, -0.02) * CFrame_Angles(0, -0.4886921905584123, -0.24434609527920614) } do
                add(p115, "Part", "Toast", Vector3.new(0.24, 0.055, 0.4), v * CFrame.new(0, 0.03, 0), p117, nil, nil);
                local v123 = v * CFrame.new(0, 0.0725, 0);
                local success5, result5 = pcall(Color3.fromHex, "#F4B02C");
                add(p115, "Part", "Cheese", Vector3.new(0.262, 0.03, 0.42), v123, success5 and result5 and result5 or Color3.new(0.2, 0.2, 0.2), nil, nil);
                add(p115, "Part", "Toast", Vector3.new(0.24, 0.055, 0.4), v * CFrame.new(0, 0.115, 0), p117, nil, nil);
                local v124 = i;
                local v125 = v;

                for i2 = -1, 1 do
                    local v126 = v125 * CFrame.new(0, 0.1495, i2 * 0.11) * CFrame_Angles(0, math_rad(20 * v124), 0);
                    local v127, v128, v129 = p117:Lerp(Color3_new_ret2, 0.5);
                    add(p115, "Part", "GrillMark", Vector3.new(0.2, 0.03, 0.03), v126, v127, v128, v129);
                    local _ = i2;
                end;
            end;

            for i = 0, 2 do
                local Vector3_new_ret = Vector3.new(0.18, 0.07, i * 0.04 + 0.2);
                local Vector3_new_ret2 = Vector3.new(0.32, 0.07, i * 0.04 + 0.08);
                local success5, result5 = pcall(Color3.fromHex, "#6F8F3A");
                rod(p115, "Pickle", Vector3_new_ret, Vector3_new_ret2, 0.04, success5 and result5 and result5 or Color3.new(0.2, 0.2, 0.2));
                local _ = i;
            end;
        end
    },
    Pancakes = {
        Grip = -0.06,

        Build = function(p130, p131, p132) -- Line: 185, Name: Build
            -- upvalues: plate (copy), Color3_new_ret2 (copy), SmoothPlastic (copy), add (copy), u2 (copy), CFrame_Angles (copy), math_rad (copy)
            plate(p130, p131);

            for i = 0, 3 do
                local v133 = 0.48 - i * 0.012;
                local v134;

                if i % 2 == 0 then
                    v134 = p132;
                else
                    v134 = p132:Lerp(Color3_new_ret2, 0.12);
                end;

                local CFrame_new_ret = CFrame.new(i % 2 * 0.02 or 0, i * 0.062 + 0.055 + 0.029, -(i % 3) * 0.012 or 0);
                add(p130, "Part", "Pancake", Vector3.new(0.058, v133, v133), CFrame_new_ret * u2, v134, SmoothPlastic, 0).Shape = Enum.PartType.Cylinder;
                local v135 = 0.526 - i * 0.012;
                local success5, result5 = pcall(Color3.fromHex, "#EBC489");
                local v136 = success5 and result5 and result5 or Color3.new(0.2, 0.2, 0.2);
                local CFrame_new_ret2 = CFrame.new(i % 2 * 0.02 or 0, i * 0.062 + 0.075 + 0.01, -(i % 3) * 0.012 or 0);
                add(p130, "Part", "Edge", Vector3.new(0.02, v135, v135), CFrame_new_ret2 * u2, v136, SmoothPlastic, 0).Shape = Enum.PartType.Cylinder;
                local _ = i;
            end;

            local success5, result5 = pcall(Color3.fromHex, "#7A3A12");
            local v137 = success5 and result5 and result5 or Color3.new(0.2, 0.2, 0.2);
            add(p130, "Part", "Syrup", Vector3.new(0.033, 0.36, 0.36), CFrame.new(0.02, 0.3065, 0) * u2, v137, SmoothPlastic, 0).Shape = Enum.PartType.Cylinder;

            for i, v in {
                [20] = 0.305,
                [130] = 0.275,
                [215] = 0.27,
                [300] = 0.27
            } do
                local v138 = CFrame.new(0.02, 0, 0) * CFrame_Angles(0, math_rad(i), 0);
                add(p130, "Part", "Drip", Vector3.new(0.055, 0.158, 0.08), v138 * CFrame.new(0, 0.244, 0.04 - v), v137, nil, nil);
                add(p130, "Part", "Drip", Vector3.new(0.06, 0.026, v - 0.14), v138 * CFrame.new(0, 0.31, -(v + 0.12) / 2), v137, nil, nil);
            end;

            local v139 = CFrame.new(0.02, 0.335, 0) * CFrame_Angles(0, 0.5235987755982988, 0);
            local success6, result6 = pcall(Color3.fromHex, "#FBE08A");
            add(p130, "Part", "Butter", Vector3.new(0.12, 0.05, 0.12), v139, success6 and result6 and result6 or Color3.new(0.2, 0.2, 0.2), nil, nil);
        end
    },
    Pie = {
        Grip = -0.06,

        Build = function(p140, p141, p142) -- Line: 202, Name: Build
            -- upvalues: plate (copy), layer (copy), add (copy), Color3_new_ret (copy), u5 (copy)
            plate(p140, p141);
            local success5, result5 = pcall(Color3.fromHex, "#D7A05A");
            local v143 = success5 and result5 and result5 or Color3.new(0.2, 0.2, 0.2);
            layer(p140, "Crust", 0.055, 0.035, v143, 0.01);
            layer(p140, "Filling", 0.09, 0.16, p142);
            layer(p140, "Crust", 0.25, 0.03, v143, 0.006);
            add(p140, "Part", "Rim", Vector3.new(0.46, 0.27, 0.07), CFrame.new(0, 0.185, 0.27), v143, nil, nil);

            for i = -2, 2 do
                local v144, v145, v146 = v143:Lerp(Color3_new_ret, 0.12);
                add(p140, "Part", "Crimp", Vector3.new(0.1, 0.1, 0.1), CFrame.new(i * 0.1, 0.31, 0.27), v144, v145, v146).Shape = Enum.PartType.Ball;
                local _ = i;
            end;

            for _, v in { { -0.05, 0.1 }, { 0.06, 0.02 }, { 0, -0.09 } } do
                local v147 = v[1];
                local v148 = v[2];
                local v149, v150, v151 = p142:Lerp(Color3_new_ret, 0.1);
                local v152 = add(p140, "Part", "Cherry", Vector3.new(0.08, 0.08, 0.08), CFrame.new(v147, 0.28, v148), v149, v150, v151);
                v152.Shape = Enum.PartType.Ball;
                v152.Reflectance = 0.1;
            end;

            local CFrame_new_ret = CFrame.new(-0.02, 0.33, 0.16);
            local v153, v154, v155 = u5:Lerp(Color3_new_ret, 0.4);
            local v156 = add(p140, "Part", "Cream", Vector3.new(0.16, 0.12, 0.16), CFrame_new_ret, v153, v154, v155);
            local SpecialMesh = Instance.new("SpecialMesh");
            SpecialMesh.MeshType = Enum.MeshType.Sphere;
            SpecialMesh.Parent = v156;
        end
    },
    Sundae = {
        Grip = -0.02,

        Build = function(p157, p158, p159) -- Line: 218, Name: Build
            -- upvalues: add (copy), u2 (copy), u6 (copy), Metal (copy), u5 (copy), Color3_new_ret (copy), rod (copy), CFrame_Angles (copy)
            add(p157, "Part", "Dish", Vector3.new(0.06, 0.46, 0.46), CFrame.new(0, 0.03, 0) * u2, p158, nil, nil).Shape = Enum.PartType.Cylinder;
            add(p157, "Part", "Dish", Vector3.new(0.08, 0.6, 0.6), CFrame.new(0, 0.09, 0) * u2, p158, nil, nil).Shape = Enum.PartType.Cylinder;
            add(p157, "Part", "DishLine", Vector3.new(0.014, 0.648, 0.648), CFrame.new(0, 0.099, 0) * u2, u6, Metal, nil).Shape = Enum.PartType.Cylinder;
            local success5, result5 = pcall(Color3.fromHex, "#FFF1CF");
            local v160 = success5 and result5 and result5 or Color3.new(0.2, 0.2, 0.2);
            add(p157, "Part", "Scoop", Vector3.new(0.29, 0.29, 0.29), CFrame.new(-0.13, 0.22, 0.04), v160, nil, nil).Shape = Enum.PartType.Ball;
            local success6, result6 = pcall(Color3.fromHex, "#F3A9B5");
            local v161 = success6 and result6 and result6 or Color3.new(0.2, 0.2, 0.2);
            add(p157, "Part", "Scoop", Vector3.new(0.29, 0.29, 0.29), CFrame.new(0.14, 0.22, 0.04), v161, nil, nil).Shape = Enum.PartType.Ball;
            local success7, result7 = pcall(Color3.fromHex, "#7A4A2C");
            local v162 = success7 and result7 and result7 or Color3.new(0.2, 0.2, 0.2);
            add(p157, "Part", "Scoop", Vector3.new(0.29, 0.29, 0.29), CFrame.new(0, 0.23, -0.13), v162, nil, nil).Shape = Enum.PartType.Ball;
            local v163 = add(p157, "Part", "Fudge", Vector3.new(0.42, 0.12, 0.36), CFrame.new(0, 0.35, 0), p159, nil, nil);
            local SpecialMesh = Instance.new("SpecialMesh");
            SpecialMesh.MeshType = Enum.MeshType.Sphere;
            SpecialMesh.Parent = v163;

            for i = 0, 4 do
                local v164 = i * 1.2566 + 0.3;
                local v165 = add(p157, "Part", "FudgeDrip", Vector3.new(0.06, 0.16, 0.06), CFrame.new(math.cos(v164) * 0.2, 0.3, math.sin(v164) * 0.17), p159, nil, nil);
                local SpecialMesh2 = Instance.new("SpecialMesh");
                SpecialMesh2.MeshType = Enum.MeshType.Sphere;
                SpecialMesh2.Parent = v165;
                local _ = i;
            end;

            local v166 = add(p157, "Part", "Cream", Vector3.new(0.27, 0.15, 0.27), CFrame.new(0, 0.42, 0), u5, nil, nil);
            local SpecialMesh2 = Instance.new("SpecialMesh");
            SpecialMesh2.MeshType = Enum.MeshType.Sphere;
            SpecialMesh2.Parent = v166;
            local CFrame_new_ret = CFrame.new(0, 0.49, 0);
            local v167, v168, v169 = u5:Lerp(Color3_new_ret, 0.4);
            local v170 = add(p157, "Part", "Cream", Vector3.new(0.17, 0.13, 0.17), CFrame_new_ret, v167, v168, v169);
            local SpecialMesh3 = Instance.new("SpecialMesh");
            SpecialMesh3.MeshType = Enum.MeshType.Sphere;
            SpecialMesh3.Parent = v170;
            local success8, result8 = pcall(Color3.fromHex, "#C4081F");
            local v171 = success8 and result8 and result8 or Color3.new(0.2, 0.2, 0.2);
            local v172 = add(p157, "Part", "Cherry", Vector3.new(0.13, 0.13, 0.13), CFrame.new(0.01, 0.59, 0), v171, nil, nil);
            v172.Shape = Enum.PartType.Ball;
            v172.Reflectance = 0.12;
            local success9, result9 = pcall(Color3.fromHex, "#5B7A2C");
            rod(p157, "CherryStem", Vector3.new(0.01, 0.65, 0), Vector3.new(0.07, 0.75, 0.02), 0.02, success9 and result9 and result9 or Color3.new(0.2, 0.2, 0.2));
            local v173 = CFrame.new(-0.2, 0.42, 0.1) * CFrame_Angles(0.17453292519943295, 0.4363323129985824, 0.2792526803190927);
            local success10, result10 = pcall(Color3.fromHex, "#E0AE63");
            add(p157, "Part", "Wafer", Vector3.new(0.1, 0.36, 0.02), v173, success10 and result10 and result10 or Color3.new(0.2, 0.2, 0.2), nil, nil);
        end
    },
    Cake = {
        Grip = -0.06,

        Build = function(p174, p175, p176) -- Line: 238, Name: Build
            -- upvalues: plate (copy), layer (copy), add (copy), u5 (copy), Color3_new_ret (copy), CFrame_Angles (copy)
            plate(p174, p175);
            local success5, result5 = pcall(Color3.fromHex, "#FFF1DC");
            local v177 = success5 and result5 and result5 or Color3.new(0.2, 0.2, 0.2);
            layer(p174, "Sponge", 0.055, 0.1, p176);
            local success6, result6 = pcall(Color3.fromHex, "#C23B4C");
            layer(p174, "Filling", 0.155, 0.035, success6 and result6 and result6 or Color3.new(0.2, 0.2, 0.2));
            layer(p174, "Cream", 0.19, 0.025, v177);
            layer(p174, "Sponge", 0.215, 0.1, p176);
            local success7, result7 = pcall(Color3.fromHex, "#C23B4C");
            layer(p174, "Filling", 0.315, 0.035, success7 and result7 and result7 or Color3.new(0.2, 0.2, 0.2));
            layer(p174, "Cream", 0.35, 0.025, v177);
            layer(p174, "Frosting", 0.375, 0.05, v177, 0.012);
            add(p174, "Part", "FrostingBack", Vector3.new(0.42, 0.37, 0.045), CFrame.new(0, 0.24, 0.26), v177, nil, nil);

            for _, v in { -0.12, 0.12 } do
                local CFrame_new_ret = CFrame.new(v, 0.45, 0.17);
                local v178, v179, v180 = u5:Lerp(Color3_new_ret, 0.3);
                local v181 = add(p174, "Part", "Rosette", Vector3.new(0.13, 0.1, 0.13), CFrame_new_ret, v178, v179, v180);
                local SpecialMesh = Instance.new("SpecialMesh");
                SpecialMesh.MeshType = Enum.MeshType.Sphere;
                SpecialMesh.Parent = v181;
                local v182 = add(p174, "Part", "Rosette", Vector3.new(0.075, 0.08, 0.075), CFrame.new(v, 0.495, 0.17), u5, nil, nil);
                local SpecialMesh2 = Instance.new("SpecialMesh");
                SpecialMesh2.MeshType = Enum.MeshType.Sphere;
                SpecialMesh2.Parent = v182;
            end;

            local CFrame_new_ret = CFrame.new(0, 0.49, 0.06);
            local success8, result8 = pcall(Color3.fromHex, "#D2182F");
            local v183 = add(p174, "Part", "Berry", Vector3.new(0.14, 0.17, 0.14), CFrame_new_ret, success8 and result8 and result8 or Color3.new(0.2, 0.2, 0.2), nil, nil);
            local SpecialMesh = Instance.new("SpecialMesh");
            SpecialMesh.MeshType = Enum.MeshType.Sphere;
            SpecialMesh.Parent = v183;
            local v184 = CFrame.new(0, 0.575, 0.06) * CFrame_Angles(0, 0.5235987755982988, 0);
            local success9, result9 = pcall(Color3.fromHex, "#4E9A45");
            local v185 = add(p174, "Part", "BerryLeaf", Vector3.new(0.12, 0.03, 0.05), v184, success9 and result9 and result9 or Color3.new(0.2, 0.2, 0.2), nil, nil);
            local SpecialMesh2 = Instance.new("SpecialMesh");
            SpecialMesh2.MeshType = Enum.MeshType.Sphere;
            SpecialMesh2.Parent = v185;
            local v186 = CFrame.new(0, 0.597, 0.06) * CFrame_Angles(0, -0.6981317007977318, 0);
            local success10, result10 = pcall(Color3.fromHex, "#5FAE52");
            local v187 = add(p174, "Part", "BerryLeaf", Vector3.new(0.12, 0.03, 0.05), v186, success10 and result10 and result10 or Color3.new(0.2, 0.2, 0.2), nil, nil);
            local SpecialMesh3 = Instance.new("SpecialMesh");
            SpecialMesh3.MeshType = Enum.MeshType.Sphere;
            SpecialMesh3.Parent = v187;
        end
    }
};

local function make(p189) -- Line: 259
    -- upvalues: u188 (copy), u5 (copy)
    local v190 = u188[p189.Id] or u188.Cake;
    local v191 = {
        M = Instance.new("Model"),
        P = {}
    };
    v191.M.Name = "JBS_Food";
    local Build = v190.Build;
    local success5, result5 = pcall(Color3.fromHex, p189.Colors and p189.Colors[1] or "");
    local v192 = success5 and result5 and result5 or (u5 or Color3.new(0.2, 0.2, 0.2));
    local success6, result6 = pcall(Color3.fromHex, p189.Colors and p189.Colors[2] or "");
    Build(v191, v192, success6 and result6 and result6 or Color3.new(0.2, 0.2, 0.2));

    return v191, v190;
end;

function v1.Has(p193) -- Line: 268
    -- upvalues: u188 (copy)
    return u188[p193] ~= nil;
end;

function v1.Hold(p194, p195) -- Line: 276
    -- upvalues: make (copy), CFrame_Angles (copy)
    local v196, v197 = make(p195);
    local v198 = p194.Size.Y * 0.15 + 0.13;
    local v199 = p194.CFrame * CFrame.new(0, -p194.Size.Y * 0.35, 0) * CFrame_Angles(-1.9198621771937625, 0, 0) * CFrame.new(0, 0.05 - v197.Grip, -v198);

    for _, v in v196.P do
        v[1].CFrame = v199 * v[2];
        local WeldConstraint = Instance.new("WeldConstraint");
        WeldConstraint.Part0 = p194;
        WeldConstraint.Part1 = v[1];
        WeldConstraint.Parent = v[1];
    end;

    return v196.M;
end;

function v1.Display(p200) -- Line: 291
    -- upvalues: make (copy)
    local v201 = make(p200);
    local v202 = Vector3.new(1, 1, 1) * (1 / 0);
    local v203 = Vector3.new(-1, -1, -1) * (1 / 0);

    for _, v in v201.P do
        local v204 = v[1];
        local v205 = v[2];
        v204.Anchored = true;
        v204.CFrame = v205;
        local v206 = (v205.XVector * v204.Size.X):Abs() + (v205.YVector * v204.Size.Y):Abs() + (v205.ZVector * v204.Size.Z):Abs();
        v202 = v202:Min(v205.Position - v206 / 2);
        v203 = v203:Max(v205.Position + v206 / 2);
    end;

    v201.M.WorldPivot = CFrame.new(0, (v202.Y + v203.Y) / 2, 0);

    return v201.M, v203.Y - v202.Y, math.max(v203.X - v202.X, v203.Z - v202.Z);
end;

return v1;