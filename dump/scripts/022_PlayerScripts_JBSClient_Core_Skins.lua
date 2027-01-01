-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local SkinThemes = require(script.Parent:WaitForChild("SkinThemes"));
local FinishRules = require(game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("FinishRules"));
local GemFinish = require(game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("GemFinish"));
local Progression = require(game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Progression"));
local FinishMesh = require(script.Parent:WaitForChild("FinishMesh"));
local u1 = {};
local u2 = nil;
pcall(function() -- Line: 40
    -- upvalues: u2 (ref)
    u2 = require(script.Parent.Settings);
end);

local function reduced() -- Line: 43
    -- upvalues: u2 (ref)
    local success, result = pcall(function() -- Line: 44
        -- upvalues: u2 (ref)
        local v3;

        if u2 == nil then
            v3 = false;
        else
            v3 = u2.Get().ReducedMotion == true;
        end;

        return v3;
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local Color3_fromRGB_ret = Color3.fromRGB(240, 100, 18);
local Color3_fromRGB_ret2 = Color3.fromRGB(206, 54, 8);
local Color3_fromRGB_ret3 = Color3.fromRGB(40, 25, 22);
local Color3_fromRGB_ret4 = Color3.fromRGB(168, 74, 42);
local Color3_fromRGB_ret5 = Color3.fromRGB(232, 240, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(186, 122, 26);
local Color3_fromRGB_ret7 = Color3.fromRGB(132, 162, 192);
local u4 = { Color3.fromRGB(44, 28, 128), Color3.fromRGB(96, 40, 168), Color3.fromRGB(30, 66, 160) };
local u5 = { Color3.fromRGB(88, 60, 196), Color3.fromRGB(124, 52, 184), Color3.fromRGB(44, 104, 196) };
local u6 = { Color3.fromRGB(40, 22, 112), Color3.fromRGB(82, 24, 112), Color3.fromRGB(20, 50, 120) };
local Color3_fromRGB_ret8 = Color3.fromRGB(58, 30, 120);
local u7 = { Color3.fromRGB(52, 35, 154), Color3.fromRGB(110, 47, 190), Color3.fromRGB(33, 76, 182) };
local u8 = {
    Frame = true,
    LampStem = true,
    BackPost = true,
    FrontLeg = true,
    Leg = true,
    BenchLeg = true,
    ThronePost = true,
    ThroneLeg = true
};
local Color3_fromRGB_ret9 = Color3.fromRGB(244, 190, 92);
local Color3_fromRGB_ret10 = Color3.fromRGB(70, 56, 150);
local Color3_fromRGB_ret11 = Color3.fromRGB(236, 232, 255);
local u9 = {
    Rainbow = {
        Reflectance = 0.12,
        Material = Enum.Material.SmoothPlastic,
        Light = { Color3.fromRGB(255, 80, 80), 0.8, 7 }
    },
    Lava = {
        Material = Enum.Material.CrackedLava,
        Light = { Color3.fromRGB(255, 110, 40), 1.1, 8 },
        Spark = {
            Rate = 5,
            Life = 1.1,
            Size = 0.11,
            Rise = 1.6,
            Color = Color3.fromRGB(255, 120, 30)
        }
    },
    Glow = {
        Reflectance = 0.45,
        Material = Enum.Material.SmoothPlastic,
        Light = { Color3.fromRGB(240, 246, 255), 2.6, 11 },
        Halo = {
            Size = 3.2,
            Color = Color3.fromRGB(225, 238, 255)
        },
        Spark = {
            Rate = 9,
            Life = 1,
            Size = 0.22,
            Rise = 0.4,
            Color = Color3.fromRGB(255, 255, 255)
        }
    },
    Ghost = {
        Transparency = 0.78,
        Material = Enum.Material.Neon,
        Light = { Color3.fromRGB(190, 220, 255), 0.8, 7 }
    },
    Stardust = {
        Reflectance = 0.18,
        Material = Enum.Material.SmoothPlastic,
        Light = { Color3.fromRGB(150, 116, 255), 0.55, 6 },
        Spark = {
            Rate = 6,
            Life = 2,
            Size = 0.14,
            Rise = 0.25,
            Color = Color3.fromRGB(226, 216, 255)
        }
    },
    Neon = {},
    Gold = {
        Reflectance = 0.5,
        Material = Enum.Material.Foil,
        Light = { Color3.fromRGB(255, 205, 96), 1.8, 10 },
        Spark = {
            Rate = 4,
            Life = 0.8,
            Size = 0.15,
            Rise = 0,
            Color = Color3.fromRGB(255, 226, 140)
        }
    }
};
u1.Effects = u9;

local function hex(p10, p11) -- Line: 80
    local success, result = pcall(Color3.fromHex, p10 or "");

    return success and result and result or p11;
end;

local function materialOf(u12) -- Line: 85
    local success, result = pcall(function() -- Line: 86
        -- upvalues: u12 (copy)
        return Enum.Material[u12];
    end);

    if success then
        return result;
    end;

    return nil;
end;

function u1.FinishSets(p13, p14, p15) -- Line: 100
    -- upvalues: FinishMesh (copy), FinishRules (copy)
    local v16;

    if p13:IsA("Model") then
        v16 = p13.PrimaryPart;
    else
        v16 = nil;
    end;

    local v17 = {};
    local v18 = {};

    for _, descendant in p13:GetDescendants() do
        if descendant:IsA("BasePart") and not FinishMesh.IsAdorn(descendant) then
            table.insert(v17, descendant);
            local v19 = {
                Name = descendant.Name,
                Material = descendant.Material.Name,
                Transparency = descendant.Transparency,
                FinishAttr = descendant:GetAttribute("Finish") == true,
                Primary = descendant == v16
            };
            local v20;

            if descendant.Parent == p13 or not descendant.Parent then
                v20 = nil;
            else
                v20 = descendant.Parent.Name;
            end;

            v19.Group = v20;
            v19.Inst = p13:GetAttribute("InstrumentId");
            table.insert(v18, v19);
        end;
    end;

    local Sets = FinishRules.Sets;
    local v21;

    if type(p14) == "table" then
        v21 = p14.Effect or nil;
    else
        v21 = nil;
    end;

    local v22 = Sets(v18, v21, p15 == true);
    local v23 = {
        Main = {},
        Detail = {},
        Trim = {},
        Bodied = v22.Bodied
    };

    for _, v in v22.Main do
        table.insert(v23.Main, v17[v]);

        if v22.Trim[v] then
            v23.Trim[v17[v]] = true;
        end;
    end;

    for _, v in v22.Detail do
        table.insert(v23.Detail, v17[v]);
    end;

    return v23;
end;

function u1.FinishParts(p24, p25) -- Line: 128
    -- upvalues: u1 (copy)
    return u1.FinishSets(p24, p25).Main;
end;

local u26 = {};
local u27 = nil;
local u28 = {};
local u29 = 0;
u1.SLOW_EVERY = 4;

function u1.Pace(u30, p31) -- Line: 147
    -- upvalues: u28 (copy), u29 (ref)
    if typeof(u30) ~= "Instance" then
        return;
    end;

    if p31 == nil then
        if u28[u30] ~= nil then
            u28[u30] = nil;
            u29 = u29 + 1;
        end;

        return;
    end;

    if u28[u30] == nil then
        u29 = u29 + 1;
        u30.Destroying:Once(function() -- Line: 160
            -- upvalues: u28 (ref), u30 (copy), u29 (ref)
            if u28[u30] ~= nil then
                u28[u30] = nil;
                u29 = u29 + 1;
            end;
        end);
    end;

    u28[u30] = p31;
end;

function u1.Draws(p32, p33) -- Line: 171
    if p32 == "Hold" then
        return false;
    end;

    return p32 ~= "Slow" and true or p33 % 4 == 0;
end;

local function paceOf(p34, p35) -- Line: 181
    -- upvalues: u29 (ref), u28 (copy)
    if p34.PaceGen ~= u29 then
        p34.PaceGen = u29;
        p34.Holder = nil;

        for i in u28 do
            if p35:IsDescendantOf(i) then
                p34.Holder = i;
                break;
            end;
        end;
    end;

    if p34.Holder then
        return u28[p34.Holder];
    end;

    return nil;
end;

local function along(p36) -- Line: 195
    local v37 = Vector3.new(1, 1, 1) * (1 / 0);
    local v38 = Vector3.new(-1, -1, -1) * (1 / 0);

    for _, v in p36 do
        v37 = v37:Min(v.Position);
        v38 = v38:Max(v.Position);
    end;

    local v39 = v38 - v37;
    local v40 = v39.Y >= v39.X and v39.Y >= v39.Z and Vector3.new(0, 1, 0) or (v39.X >= v39.Z and Vector3.new(1, 0, 0) or Vector3.new(0, 0, 1));
    local v41 = v37:Dot(v40);
    local math_max_ret = math.max(0.01, v39:Dot(v40));
    local v42 = {};

    for i, v in p36 do
        local v43 = (v.Position:Dot(v40) - v41) / math_max_ret;
        v42[i] = math.clamp(v43, 0, 1);
    end;

    return v42;
end;

local function ring(p44, p45) -- Line: 211
    local v46 = p45 % 1 * #p44;
    local v47 = math.floor(v46) % #p44;

    return p44[v47 + 1]:Lerp(p44[(v47 + 1) % #p44 + 1], v46 - math.floor(v46));
end;

local function setGlow(p48, p49) -- Line: 225
    p48.EmissiveStrength = p49;
end;

local function setTube(p50, p51, p52) -- Line: 228
    p50.Was = p50.Was or {};

    if p50.Was[p51] == nil then
        p50.Was[p51] = { p51.Color, p51.EmissiveTint };
    end;

    p51.Color = p52;
    p51.EmissiveTint = p52;
end;

local function putTube(p53, p54) -- Line: 236
    local v55 = p54[2];
    p53.Color = p54[1];
    p53.EmissiveTint = v55;
end;

local function nudge(p56) -- Line: 242
    if p56.Limb then
        p56.Flip = not p56.Flip;
        p56.Limb.Part.Transparency = p56.Limb.Transparency + (p56.Flip and 0.004 or 0);
    end;
end;

local function drawStep(p57, p58) -- Line: 249
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), u7 (copy), u6 (copy), u5 (copy), u4 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), setGlow (copy), setTube (copy)
    local Effect = p57.Effect;

    if Effect == "Rainbow" then
        local v59 = p58 / 3 % 1;
        local Color3_fromHSV_ret = Color3.fromHSV(v59, 1, 1);
        local Color3_fromHSV_ret2 = Color3.fromHSV(v59, 1, 0.85);

        for _, v in p57.Base do
            local v60;

            if v.Lit then
                v60 = Color3_fromHSV_ret2;
            else
                v60 = Color3_fromHSV_ret;
            end;

            v.Part.Color = v60;
        end;

        if p57.Light then
            p57.Light.Color = Color3.fromHSV(v59, 0.75, 1);
        end;

        if p57.Limb then
            p57.Flip = not p57.Flip;
            p57.Limb.Part.Transparency = p57.Limb.Transparency + (p57.Flip and 0.004 or 0);
        end;
    elseif Effect == "Lava" then
        for i, v in p57.Base do
            if v.Hot then
                local v61 = math.sin(p58 * 1.5 + p57.At[i] * 5) * 0.5 + 0.5;
                v.Part.Color = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret, v61);
            end;
        end;

        if p57.Light then
            p57.Light.Brightness = p57.LightBase * (math.sin(p58 * 1.5) * 0.2 + 0.8);
        end;
    else
        if Effect == "Stardust" then
            for i, v in p57.Base do
                if v.Still then
                    if v.Twinkle then
                        local v62 = math.sin(p58 * (1.1 + 0.37 * (i % 5)) + i * 2.4) * 0.5 + 0.5;
                        v.Part.Color = Color3_fromRGB_ret10:Lerp(Color3_fromRGB_ret11, v62 * v62);
                    end;
                else
                    local Part = v.Part;
                    local v63;

                    if v.Cloth then
                        v63 = u7;
                    elseif v.Board then
                        v63 = u6;
                    elseif v.Lit then
                        v63 = u5;
                    else
                        v63 = u4;
                    end;

                    local v64 = (p58 / 9 + p57.At[i] * 0.55) % 1 * #v63;
                    local v65 = math.floor(v64) % #v63;
                    Part.Color = v63[v65 + 1]:Lerp(v63[(v65 + 1) % #v63 + 1], v64 - math.floor(v64));
                end;
            end;

            if p57.Limb then
                p57.Flip = not p57.Flip;
                p57.Limb.Part.Transparency = p57.Limb.Transparency + (p57.Flip and 0.004 or 0);
            end;

            for _, v in p57.Stars or {} do
                local v66 = math.sin(p58 * v.Speed + v.Phase) * 0.5 + 0.5;
                local v67 = math.max(1 - v66 * v66, 0) * (1 - (v.Least or 0.1));

                for _, v2 in v.Parts do
                    v2.Transparency = v67;
                end;
            end;

            for i, v in p57.Sky or {} do
                v.Offset = Vector2.new(math.sin(p58 * 0.32 + i) * 0.28, 0);
                v.Rotation = math.sin(p58 * 0.21 + i) * 16 + 40;
            end;

            for _, v in p57.Glow or {} do
                local v68 = math.sin(p58 * (v.Speed or 1.3) + (v.Phase or 0)) * 0.5 + 0.5;
                local v69 = v.Low or 0.4;
                pcall(setGlow, v.SA, (v.Base or 1.5) * (v69 + ((v.High or 1) - v69) * v68));
            end;

            return;
        end;

        if Effect == "Neon" then
            local Theme = p57.Theme;
            local v70 = p58 / Theme.Seconds;

            for i, v in p57.Base do
                if v.Lit then
                    local Part = v.Part;
                    local Tube = Theme.Tube;
                    local v71 = (v70 + p57.At[i] * 0.9) % 1 * #Tube;
                    local v72 = math.floor(v71) % #Tube;
                    Part.Color = Tube[v72 + 1]:Lerp(Tube[(v72 + 1) % #Tube + 1], v71 - math.floor(v71));
                elseif v.Gloss then
                    local Part = v.Part;
                    local v73;

                    if v.Chrome then
                        v73 = Theme.Chrome;
                    else
                        v73 = Theme.Gloss;
                    end;

                    local v74 = (v70 * 0.5 + p57.At[i] * 0.8) % 1 * #v73;
                    local v75 = math.floor(v74) % #v73;
                    Part.Color = v73[v75 + 1]:Lerp(v73[(v75 + 1) % #v73 + 1], v74 - math.floor(v74));
                end;
            end;

            for _, v in p57.Lines or {} do
                local Tube = Theme.Tube;
                local v76 = (v70 + v.At) % 1 * #Tube;
                local v77 = math.floor(v76) % #Tube;
                local v78 = Tube[v77 + 1]:Lerp(Tube[(v77 + 1) % #Tube + 1], v76 - math.floor(v76));
                local v79 = v;

                for _, v2 in v.Parts or {} do
                    v2.Color = v78;
                end;

                for _, v2 in v79.SAs or {} do
                    pcall(setTube, v79, v2, v78);
                end;
            end;

            if p57.Light then
                local Light = p57.Light;
                local Tube = Theme.Tube;
                local v80 = (v70 + 0.4) % 1 * #Tube;
                local v81 = math.floor(v80) % #Tube;
                Light.Color = Tube[v81 + 1]:Lerp(Tube[(v81 + 1) % #Tube + 1], v80 - math.floor(v80));
            end;

            if p57.Limb then
                p57.Flip = not p57.Flip;
                p57.Limb.Part.Transparency = p57.Limb.Transparency + (p57.Flip and 0.004 or 0);
            end;

            for i, v in p57.Sky or {} do
                v.Offset = Vector2.new(math.sin(p58 * 0.5 + i) * 0.3, 0);
            end;

            return;
        end;

        if Effect == "Ghost" then
            local v82 = math.sin(p58 * 1.1) * 0.5 + 0.5;

            for _, v in p57.Base do
                v.Part.Transparency = math.max(v.Transparency, v82 * 0.1 + 0.74);
            end;

            return;
        end;

        if Effect == "Glow" and p57.Light then
            p57.Light.Brightness = p57.LightBase * (math.sin(p58 * 2) * 0.15 + 0.85);
        end;
    end;
end;

local function ensureLoop() -- Line: 338
    -- upvalues: u27 (ref), RunService (copy), u26 (copy), u2 (ref), u1 (copy), paceOf (copy), drawStep (copy)
    if u27 then
        return;
    end;

    local u83 = 0;
    local u84 = 0;
    u27 = RunService.Heartbeat:Connect(function(p85) -- Line: 344
        -- upvalues: u83 (ref), u26 (ref), u27 (ref), u2 (ref), u84 (ref), u1 (ref), paceOf (ref), drawStep (ref)
        u83 = u83 + p85;

        if u83 < 0.05 then
            return;
        end;

        u83 = 0;

        if next(u26) == nil then
            u27:Disconnect();
            u27 = nil;

            return;
        end;

        local success, result = pcall(function() -- Line: 44
            -- upvalues: u2 (ref)
            local v86;

            if u2 == nil then
                v86 = false;
            else
                v86 = u2.Get().ReducedMotion == true;
            end;

            return v86;
        end);

        if success then
            success = result == true;
        end;

        if success then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v87 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0);
        local os_clock_ret = os.clock();
        u84 = u84 + 1;
        local v88 = u84 % 2 == 1;

        for i in u26 do
            if not v88 or i.Effect == "Rainbow" then
                local v89 = i.Base[1] and i.Base[1].Part;

                if v89 and v89:IsDescendantOf(game) then
                    i.Gone = nil;

                    if i.Preview then
                        if u1.Draws(paceOf(i, v89), u84) then
                            drawStep(i, os_clock_ret);
                        end;
                    elseif (v89.Position - v87).Magnitude < 110 then
                        drawStep(i, os_clock_ret);
                    end;
                else
                    if i.Gone then
                        u26[i] = nil;
                    end;

                    i.Gone = true;
                end;
            end;
        end;
    end);
end;

function u1.Paint(p90, p91, p92) -- Line: 397
    -- upvalues: u9 (copy), SkinThemes (copy), along (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), u8 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), u2 (ref), drawStep (copy), u26 (copy), u27 (ref), RunService (copy), u1 (copy), paceOf (copy)
    local v93 = p92 or {};

    if type(p91) ~= "table" or (#p90 == 0 or not (p91.Effect or p91.Colors and p91.Colors[1])) then
        return nil;
    end;

    local v94 = {
        Base = {},
        Extra = {},
        Item = p91,
        Preview = v93.Preview == true
    };
    local v95 = v93.Trim ~= nil;

    for i, v in p90 do
        v94.Base[i] = {
            Part = v,
            Color = v.Color,
            Material = v.Material,
            Reflectance = v.Reflectance,
            Transparency = v.Transparency
        };
    end;

    local Effect = p91.Effect;
    local v96;

    if Effect then
        v96 = u9[Effect];
    else
        v96 = Effect;
    end;

    if not v96 then
        local v97 = p91.Colors[1];
        local Color3_new_ret = Color3.new(1, 1, 1);
        local success, result = pcall(Color3.fromHex, v97 or "");

        if success then
            Color3_new_ret = result or Color3_new_ret;
        end;

        local success2, result2 = pcall(Color3.fromHex, p91.Colors[2] or "");
        local v98;

        if success2 then
            v98 = result2 or Color3_new_ret;
        else
            v98 = Color3_new_ret;
        end;

        local v99;

        if p91.Material then
            local Material = p91.Material;
            local v100;
            v100, v99 = pcall(function() -- Line: 86
                -- upvalues: Material (copy)
                return Enum.Material[Material];
            end);

            if not v100 then
                v99 = nil;
            end;
        else
            v99 = nil;
        end;

        local v101;

        if p91.TrimMaterial then
            local TrimMaterial = p91.TrimMaterial;
            local v102;
            v102, v101 = pcall(function() -- Line: 86
                -- upvalues: TrimMaterial (copy)
                return Enum.Material[TrimMaterial];
            end);

            if not v102 then
                v101 = nil;
            end;
        else
            v101 = v99;
        end;

        local v103;

        if v95 then
            if v93.Bodied == true then
                v103 = not v93.Second and (p91.Pattern == "Trim" and true or p91.Pattern == "Alternate");
            else
                v103 = false;
            end;
        else
            v103 = v95;
        end;

        local v104;

        if p91.Pattern == "Trim" and not (v93.Second or v103) then
            v104 = u1.TrimOf(p90, v93.Whole);
        else
            v104 = nil;
        end;

        for i, v in v94.Base do
            local Part = v.Part;
            local v105;

            if v93.Second then
                v105 = v93.Second[Part] == true;
            elseif v103 then
                v105 = v93.Trim[Part] == true;
            elseif v104 then
                v105 = v104[i];
            elseif p91.Pattern == "Alternate" then
                v105 = i % 2 == 0;
            else
                v105 = false;
            end;

            local v106;

            if v105 and p91.Colors[2] then
                v106 = v98;
            else
                v106 = Color3_new_ret;
            end;

            Part.Color = v106;

            if not v93.Keep then
                local v107;

                if v105 then
                    v107 = v101;
                else
                    v107 = v99;
                end;

                local v108;

                if v95 then
                    if v107 == Enum.Material.Foil then
                        v108 = not v93.Trim[Part];
                    else
                        v108 = false;
                    end;
                else
                    v108 = v95;
                end;

                if v108 then
                    Part.Material = Enum.Material.Metal;
                    Part.Reflectance = v94.Preview and 0 or 0.15;
                elseif v107 then
                    Part.Material = v107;
                end;

                if p91.Reflectance and not v108 then
                    local v109;

                    if v95 and v94.Preview then
                        v109 = 0;
                    elseif v105 then
                        v109 = p91.TrimReflectance or 0;
                    else
                        v109 = p91.Reflectance;
                    end;

                    Part.Reflectance = v109;
                end;
            end;

            if p91.Wrap and not (v105 or (v93.Wrap == false or v93.NoWrap and v93.NoWrap[Part])) then
                u1.WrapPart(v94, v, p91.Wrap);
            end;
        end;

        return v94;
    end;

    v94.Effect = Effect;

    if Effect == "Neon" then
        v94.Theme = SkinThemes.Of(p91);
        v96 = {
            Material = v94.Theme.GlossMaterial,
            Reflectance = v94.Theme.Reflect,
            Light = v94.Theme.Light,
            Spark = v94.Theme.Spark
        };
    end;

    v94.At = along(p90);
    v94.Span = v93.Span or 0.6;

    if v94.Preview then
        for _, v in v94.Base do
            if v.Part:IsA("MeshPart") then
                v94.Limb = v;
                break;
            end;
        end;
    end;

    local v110 = p91.Colors and p91.Colors[1];
    local Color3_new_ret = Color3.new(1, 1, 1);
    local success, result = pcall(Color3.fromHex, v110 or "");
    local v111 = success and result and result or Color3_new_ret;
    local v112 = {};

    for i, v in v94.Base do
        v112[i] = v.Part.Size.X * v.Part.Size.Y * v.Part.Size.Z;
    end;

    local table_clone_ret = table.clone(v112);
    table.sort(table_clone_ret);
    local v113 = table_clone_ret[math.max(1, #table_clone_ret // 2)];

    for i, v in v94.Base do
        local Part = v.Part;
        local Material = v96.Material;

        if Effect == "Lava" then
            local v114;

            if v93.Lava then
                v114 = v93.Lava[Part] or 2;
            else
                v114 = i % 3;
            end;

            v.Hot = v114 == 0;
            local v115;

            if v114 == 0 then
                v115 = Enum.Material.Neon;
            elseif v114 == 1 then
                v115 = Enum.Material.CrackedLava;
            else
                v115 = Enum.Material.Basalt;
            end;

            Part.Material = v115;
            local v116;

            if v114 == 1 then
                v116 = Color3_fromRGB_ret4;
            else
                v116 = Color3_fromRGB_ret3;
            end;

            Part.Color = v116;
        elseif Effect == "Stardust" then
            local v117 = v93.Second ~= nil;
            local v118 = v112[i] < v113;
            v.Cloth = v93.Keep == true;
            local v119 = not v.Cloth;

            if v119 then
                if v117 then
                    v119 = v93.Second[Part] == true;
                else
                    v119 = i % 3 == 0;
                end;
            end;

            v.Lit = v119;
            local Lit = v.Lit;

            if Lit then
                if v117 then
                    Lit = (Part.Name == "Backrest" or Part.Name == "Back") and true or Part.Name == "BenchTop";
                else
                    Lit = v113 < v112[i];
                end;
            end;

            v.Board = Lit;
            local v120;

            if v117 then
                v120 = string.find(Part.Name, "Seat$") ~= nil and true or string.find(Part.Name, "Cushion$") ~= nil;
            else
                v120 = v117;
            end;

            v.Still = v120;
            local v121 = not (v117 or v.Cloth);

            if v121 then
                if v118 then
                    v121 = i % 4 == 1;
                else
                    v121 = v118;
                end;
            end;

            v.Twinkle = v121;

            if not v.Cloth then
                if v.Still then
                    Part.Material = Enum.Material.Fabric;
                    Part.Color = Color3_fromRGB_ret8;
                elseif v.Twinkle then
                    v.Still = true;
                    v.Lit = false;
                    Part.Material = Enum.Material.Neon;
                elseif v117 or (not v118 or v.Lit) then
                    if v.Lit then
                        Part.Material = Enum.Material.Neon;
                    else
                        local v122 = v94.Preview and 0 or v96.Reflectance;
                        Part.Material = v96.Material;
                        Part.Reflectance = v122;
                    end;
                else
                    v.Still = true;
                    local v123 = v94.Preview and 0 or 0.3;
                    Part.Material = Enum.Material.Foil;
                    Part.Color = Color3_fromRGB_ret9;
                    Part.Reflectance = v123;
                end;
            end;
        elseif Effect == "Neon" then
            local v124 = v93.Second ~= nil;

            if not v93.Keep then
                if v124 and (string.find(Part.Name, "Seat$") or string.find(Part.Name, "Cushion$")) then
                    local Velvet = v94.Theme.Velvet;
                    Part.Material = Enum.Material.Fabric;
                    Part.Color = Velvet;
                else
                    local v125;

                    if v124 then
                        v125 = u8[Part.Name] == true;
                    elseif v112[i] <= v113 then
                        v125 = i % 4 ~= 0;
                    else
                        v125 = false;
                    end;

                    v.Lit = v125;
                    v.Gloss = not v.Lit;
                    v.Chrome = not v124;
                    local v126;

                    if v.Lit then
                        v126 = Enum.Material.Neon;
                    elseif v.Chrome then
                        v126 = v94.Theme.ChromeMaterial;
                    else
                        v126 = v96.Material;
                    end;

                    Part.Material = v126;
                    Part.Reflectance = (v.Lit or v94.Preview) and 0 or v96.Reflectance;
                end;
            end;
        else
            local v127, v128;

            if Effect == "Glow" then
                local v129;

                if v93.Second then
                    v129 = v93.Second[Part];
                else
                    v129 = i % 4 ~= 0;
                end;

                if v129 then
                    Part.Material = Enum.Material.Neon;
                    Part.Color = Color3_fromRGB_ret5;
                elseif Effect == "Gold" and (i % 2 == 0 and Part.Size.X * Part.Size.Y * Part.Size.Z < v113) then
                    Part.Material = Enum.Material.Neon;
                    Part.Color = Color3_fromRGB_ret6;
                elseif Effect == "Rainbow" and not v93.Keep then
                    if v93.Second then
                        v127 = v93.Second[Part];
                    else
                        v127 = i % 3 == 0;
                    end;

                    if v127 then
                        v.Lit = true;
                        Part.Material = Enum.Material.Neon;
                    else
                        if not v93.Keep or Effect ~= "Rainbow" then
                            if v95 and (Material == Enum.Material.Foil and not v93.Trim[Part]) then
                                Material = Enum.Material.Metal;
                            end;

                            Part.Material = Material;
                        end;

                        if Effect == "Ghost" then
                            v128 = Color3_fromRGB_ret7;
                        else
                            v128 = v111;
                        end;

                        Part.Color = v128;

                        if v96.Reflectance and not v93.Keep then
                            Part.Reflectance = v95 and v94.Preview and 0 or v96.Reflectance;
                        end;

                        if v96.Transparency then
                            Part.Transparency = math.max(v.Transparency, v96.Transparency);
                        end;
                    end;
                else
                    if not v93.Keep or Effect ~= "Rainbow" then
                        if v95 and (Material == Enum.Material.Foil and not v93.Trim[Part]) then
                            Material = Enum.Material.Metal;
                        end;

                        Part.Material = Material;
                    end;

                    if Effect == "Ghost" then
                        v128 = Color3_fromRGB_ret7;
                    else
                        v128 = v111;
                    end;

                    Part.Color = v128;

                    if v96.Reflectance and not v93.Keep then
                        Part.Reflectance = v95 and v94.Preview and 0 or v96.Reflectance;
                    end;

                    if v96.Transparency then
                        Part.Transparency = math.max(v.Transparency, v96.Transparency);
                    end;
                end;
            elseif Effect == "Gold" and (i % 2 == 0 and Part.Size.X * Part.Size.Y * Part.Size.Z < v113) then
                Part.Material = Enum.Material.Neon;
                Part.Color = Color3_fromRGB_ret6;
            elseif Effect == "Rainbow" and not v93.Keep then
                if v93.Second then
                    v127 = v93.Second[Part];
                else
                    v127 = i % 3 == 0;
                end;

                if v127 then
                    v.Lit = true;
                    Part.Material = Enum.Material.Neon;
                else
                    if not v93.Keep or Effect ~= "Rainbow" then
                        if v95 and (Material == Enum.Material.Foil and not v93.Trim[Part]) then
                            Material = Enum.Material.Metal;
                        end;

                        Part.Material = Material;
                    end;

                    if Effect == "Ghost" then
                        v128 = Color3_fromRGB_ret7;
                    else
                        v128 = v111;
                    end;

                    Part.Color = v128;

                    if v96.Reflectance and not v93.Keep then
                        Part.Reflectance = v95 and v94.Preview and 0 or v96.Reflectance;
                    end;

                    if v96.Transparency then
                        Part.Transparency = math.max(v.Transparency, v96.Transparency);
                    end;
                end;
            else
                if not v93.Keep or Effect ~= "Rainbow" then
                    if v95 and (Material == Enum.Material.Foil and not v93.Trim[Part]) then
                        Material = Enum.Material.Metal;
                    end;

                    Part.Material = Material;
                end;

                if Effect == "Ghost" then
                    v128 = Color3_fromRGB_ret7;
                else
                    v128 = v111;
                end;

                Part.Color = v128;

                if v96.Reflectance and not v93.Keep then
                    Part.Reflectance = v95 and v94.Preview and 0 or v96.Reflectance;
                end;

                if v96.Transparency then
                    Part.Transparency = math.max(v.Transparency, v96.Transparency);
                end;
            end;
        end;
    end;

    if v96.Light and (not v94.Preview and v93.Light ~= false) then
        local v130 = v93.Host or p90[1];
        local PointLight = Instance.new("PointLight");
        PointLight.Name = "JBS_SkinLight";
        local v131 = v96.Light[2];
        local v132 = v96.Light[3];
        PointLight.Color = v96.Light[1];
        PointLight.Brightness = v131;
        PointLight.Range = v132;
        PointLight.Shadows = false;
        PointLight.Parent = v130;
        PointLight.Enabled = v93.Lamp ~= false;
        local v133 = v96.Light[2];
        v94.Light = PointLight;
        v94.LightBase = v133;
        table.insert(v94.Extra, PointLight);

        if v96.Halo then
            local ParticleEmitter = Instance.new("ParticleEmitter");
            ParticleEmitter.Name = "JBS_SkinHalo";
            ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds";
            ParticleEmitter.Color = ColorSequence.new(v96.Halo.Color);
            ParticleEmitter.LightEmission = 1;
            ParticleEmitter.LightInfluence = 0;
            ParticleEmitter.Rate = 5;
            ParticleEmitter.Lifetime = NumberRange.new(1.2, 1.6);
            ParticleEmitter.Size = NumberSequence.new(v96.Halo.Size);
            ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.86), NumberSequenceKeypoint.new(1, 1) });
            ParticleEmitter.Speed = NumberRange.new(0);
            ParticleEmitter.RotSpeed = NumberRange.new(-20, 20);
            ParticleEmitter.Rotation = NumberRange.new(0, 360);
            ParticleEmitter.LockedToPart = true;
            ParticleEmitter.Parent = v130;
            table.insert(v94.Extra, ParticleEmitter);
        end;

        if v96.Spark then
            local success2, result2 = pcall(function() -- Line: 44
                -- upvalues: u2 (ref)
                local v134;

                if u2 == nil then
                    v134 = false;
                else
                    v134 = u2.Get().ReducedMotion == true;
                end;

                return v134;
            end);

            if not (success2 and result2 == true) then
                local Spark = v96.Spark;
                local ParticleEmitter = Instance.new("ParticleEmitter");
                ParticleEmitter.Name = "JBS_SkinSpark";
                ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds";
                ParticleEmitter.Color = ColorSequence.new(Spark.Color);
                ParticleEmitter.LightEmission = 1;
                ParticleEmitter.Rate = Spark.Rate;
                ParticleEmitter.Lifetime = NumberRange.new(Spark.Life * 0.6, Spark.Life);
                ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.25, Spark.Size), NumberSequenceKeypoint.new(1, 0) });
                ParticleEmitter.Speed = NumberRange.new(0.05, 0.25);
                ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
                ParticleEmitter.Acceleration = Vector3.new(0, Spark.Rise, 0);
                ParticleEmitter.Parent = v93.Spark or v130;
                table.insert(v94.Extra, ParticleEmitter);
            end;
        end;
    end;

    local success2, result2 = pcall(function() -- Line: 44
        -- upvalues: u2 (ref)
        local v135;

        if u2 == nil then
            v135 = false;
        else
            v135 = u2.Get().ReducedMotion == true;
        end;

        return v135;
    end);

    if success2 then
        success2 = result2 == true;
    end;

    drawStep(v94, success2 and 0 or os.clock());

    if Effect ~= "Gold" then
        u26[v94] = true;

        if u27 then
            return v94;
        end;

        local u136 = 0;
        local u137 = 0;
        u27 = RunService.Heartbeat:Connect(function(p138) -- Line: 344
            -- upvalues: u136 (ref), u26 (ref), u27 (ref), u2 (ref), u137 (ref), u1 (ref), paceOf (ref), drawStep (ref)
            u136 = u136 + p138;

            if u136 < 0.05 then
                return;
            end;

            u136 = 0;

            if next(u26) == nil then
                u27:Disconnect();
                u27 = nil;

                return;
            end;

            local success3, result3 = pcall(function() -- Line: 44
                -- upvalues: u2 (ref)
                local v139;

                if u2 == nil then
                    v139 = false;
                else
                    v139 = u2.Get().ReducedMotion == true;
                end;

                return v139;
            end);

            if success3 then
                success3 = result3 == true;
            end;

            if success3 then
                return;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v140 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0);
            local os_clock_ret = os.clock();
            u137 = u137 + 1;
            local v141 = u137 % 2 == 1;

            for i in u26 do
                if not v141 or i.Effect == "Rainbow" then
                    local v142 = i.Base[1] and i.Base[1].Part;

                    if v142 and v142:IsDescendantOf(game) then
                        i.Gone = nil;

                        if i.Preview then
                            if u1.Draws(paceOf(i, v142), u137) then
                                drawStep(i, os_clock_ret);
                            end;
                        elseif (v142.Position - v140).Magnitude < 110 then
                            drawStep(i, os_clock_ret);
                        end;
                    else
                        if i.Gone then
                            u26[i] = nil;
                        end;

                        i.Gone = true;
                    end;
                end;
            end;
        end);
    end;

    return v94;
end;

local u143 = {
    { Enum.NormalId.Right, "Y", "Z" },
    { Enum.NormalId.Left, "Y", "Z" },
    { Enum.NormalId.Top, "X", "Z" },
    { Enum.NormalId.Bottom, "X", "Z" },
    { Enum.NormalId.Front, "X", "Y" },
    { Enum.NormalId.Back, "X", "Y" }
};

function u1.WrapPart(p144, p145, p146) -- Line: 624
    -- upvalues: u143 (copy)
    local Part = p145.Part;

    if type(p146) ~= "table" or (type(p146.Image) ~= "string" or p146.Image == "") then
        return;
    end;

    if Part:IsA("MeshPart") then
        if p145.Texture == nil then
            p145.Texture = Part.TextureID;
        end;

        Part.TextureID = p146.Image;

        return;
    end;

    local Size = Part.Size;
    local math_max_ret = math.max(Size.Y * Size.Z, Size.X * Size.Z, Size.X * Size.Y);
    local v147 = p146.Tile or 1.6;

    for _, v in u143 do
        local v148 = Size[v[2]] * Size[v[3]];

        if math_max_ret * 0.3 <= v148 and v148 > 0.004 then
            local Texture = Instance.new("Texture");
            Texture.Name = "JBS_SkinWrap";
            Texture.Texture = p146.Image;
            Texture.Face = v[1];

            if p146.Fit then
                local v149;

                if v[1] == Enum.NormalId.Right or v[1] == Enum.NormalId.Left then
                    v149 = Size.Z;
                else
                    v149 = Size.X;
                end;

                local v150;

                if v[1] == Enum.NormalId.Top or v[1] == Enum.NormalId.Bottom then
                    v150 = Size.Z;
                else
                    v150 = Size.Y;
                end;

                local v151 = math.max(v149, v150) * (type(p146.Fit) ~= "number" and 1 or p146.Fit);
                Texture.StudsPerTileU = v151;
                Texture.StudsPerTileV = v151;
                Texture.OffsetStudsU = (v151 - v149) / 2;
                Texture.OffsetStudsV = (v151 - v150) / 2;
            else
                Texture.StudsPerTileU = v147;
                Texture.StudsPerTileV = v147;
            end;

            if p146.Color then
                local Color = p146.Color;
                local Color3_new_ret = Color3.new(1, 1, 1);
                local success, result = pcall(Color3.fromHex, Color or "");

                if success then
                    Color3_new_ret = result or Color3_new_ret;
                end;

                Texture.Color3 = Color3_new_ret;
            end;

            Texture.Parent = Part;
            table.insert(p144.Extra, Texture);
        end;
    end;
end;

local function isMetal(p152) -- Line: 676
    return p152:GetAttribute("Finish") == true and true or p152.Material == Enum.Material.Metal;
end;

local function boxOf(p153) -- Line: 679
    local Size = p153.Size;
    local X = Size.X;
    local Y = Size.Y;
    local Z = Size.Z;
    local math_max_ret = math.max(X, Y, Z);
    local math_min_ret = math.min(X, Y, Z);

    return X * Y * Z, math_max_ret, X + Y + Z - math_max_ret - math_min_ret;
end;

function u1.TrimOf(p154, p155) -- Line: 687
    -- upvalues: FinishMesh (copy)
    local v156 = p155 or p154;
    local v157 = 0;

    for _, v in v156 do
        if not (FinishMesh.IsAdorn(v) or (v:GetAttribute("Finish") == true or v.Material == Enum.Material.Metal)) then
            v157 = v157 + 1;
        end;
    end;

    local v158 = {};

    for i, v in p154 do
        v158[i] = FinishMesh.IsAdorn(v);
    end;

    if v157 > 0 then
        local v159 = {};

        for i, v in p154 do
            local v160 = not v158[i] and (v:GetAttribute("Finish") == true and true or v.Material == Enum.Material.Metal);
            v159[i] = v160;
        end;

        return v159;
    end;

    local v161 = 0;
    local v162 = 0;

    for _, v in v156 do
        if not FinishMesh.IsAdorn(v) then
            local Size = v.Size;
            local X = Size.X;
            local Y = Size.Y;
            local Z = Size.Z;
            local math_max_ret = math.max(X, Y, Z);
            local math_min_ret = math.min(X, Y, Z);
            local _ = X + Y + Z - math_max_ret - math_min_ret;
            v161 = math.max(v161, X * Y * Z);
            v162 = math.max(v162, math_max_ret);
        end;
    end;

    local v163 = {};

    for i, v in p154 do
        local Size = v.Size;
        local X = Size.X;
        local Y = Size.Y;
        local Z = Size.Z;
        local math_max_ret = math.max(X, Y, Z);
        local math_min_ret = math.min(X, Y, Z);
        local v164 = X + Y + Z - math_max_ret - math_min_ret;
        local v165;

        if v161 * 0.08 <= X * Y * Z then
            v165 = true;
        elseif v162 * 0.45 <= math_max_ret then
            v165 = v164 >= 0.085;
        else
            v165 = false;
        end;

        v163[i] = not v165 and not v158[i];
    end;

    return v163;
end;

local function without(p166, p167) -- Line: 729
    local v168 = {};

    for _, v in p166 do
        if not p167[v] then
            table.insert(v168, v);
        end;
    end;

    return v168;
end;

local function variant(p169) -- Line: 741
    return game:GetService("MaterialService"):FindFirstChild(p169, true);
end;

local function rgb(p170) -- Line: 745
    return Color3.fromRGB(p170[1], p170[2], p170[3]);
end;

function u1.Aura(p171, p172, p173) -- Line: 753
    -- upvalues: GemFinish (copy), rgb (copy), u2 (ref)
    local v174 = p173 or {};
    local v175 = GemFinish.AuraOf(p172, v174.Color);
    local v176 = {};

    if not (v175 and p171) then
        return v176;
    end;

    if v175.Light then
        local PointLight = Instance.new("PointLight");
        PointLight.Name = "JBS_SkinLight";
        local Color = v175.Light.Color;
        local Color3_fromRGB_ret12 = Color3.fromRGB(Color[1], Color[2], Color[3]);
        local Brightness = v175.Light.Brightness;
        local Range = v175.Light.Range;
        PointLight.Color = Color3_fromRGB_ret12;
        PointLight.Brightness = Brightness;
        PointLight.Range = Range;
        PointLight.Shadows = false;
        PointLight.Enabled = v174.Lamp ~= false;
        PointLight.Parent = p171;
        table.insert(v176, PointLight);
    end;

    if v175.Halo then
        local Halo = v175.Halo;
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Name = "JBS_SkinHalo";
        ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds";
        ParticleEmitter.Color = ColorSequence.new(rgb(Halo.Color));
        ParticleEmitter.LightEmission = 1;
        ParticleEmitter.LightInfluence = 0;
        ParticleEmitter.Rate = Halo.Rate;
        ParticleEmitter.Lifetime = NumberRange.new(1.2, 1.6);
        ParticleEmitter.Size = NumberSequence.new(Halo.Size);
        ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 1 - Halo.Peak), NumberSequenceKeypoint.new(1, 1) });
        ParticleEmitter.Speed = NumberRange.new(0);
        ParticleEmitter.RotSpeed = NumberRange.new(-20, 20);
        ParticleEmitter.Rotation = NumberRange.new(0, 360);
        ParticleEmitter.LockedToPart = true;
        ParticleEmitter.ZOffset = -Halo.Back;
        ParticleEmitter.Parent = p171;
        table.insert(v176, ParticleEmitter);
    end;

    if v175.Spark then
        local success, result = pcall(function() -- Line: 44
            -- upvalues: u2 (ref)
            local v177;

            if u2 == nil then
                v177 = false;
            else
                v177 = u2.Get().ReducedMotion == true;
            end;

            return v177;
        end);

        if success then
            success = result == true;
        end;

        if not success then
            local Spark = v175.Spark;
            local ParticleEmitter = Instance.new("ParticleEmitter");
            ParticleEmitter.Name = "JBS_SkinSpark";
            ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds";
            ParticleEmitter.Color = ColorSequence.new(rgb(Spark.Color));
            ParticleEmitter.LightEmission = 1;
            ParticleEmitter.Rate = Spark.Rate;
            ParticleEmitter.Lifetime = NumberRange.new(Spark.Life * 0.6, Spark.Life);
            ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.25, Spark.Size), NumberSequenceKeypoint.new(1, 0) });
            ParticleEmitter.Speed = NumberRange.new(0.05, 0.25);
            ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
            ParticleEmitter.Acceleration = Vector3.new(0, Spark.Rise, 0);
            ParticleEmitter.Parent = v174.Spark or p171;
            table.insert(v176, ParticleEmitter);
        end;
    end;

    return v176;
end;

local function paintGem(p178, p179, p180, p181) -- Line: 806
    -- upvalues: GemFinish (copy), u1 (copy)
    local v182 = {
        Base = {},
        Extra = {},
        Item = p180,
        Preview = p181.Preview == true,
        Gem = p180.Gem
    };
    local v183 = GemFinish.VariantOf(p180.Gem, p179);

    for _, v in { p178.Main, p178.Detail } do
        for _, v2 in v do
            local v184 = GemFinish.SurfaceOf(p179, v2.Name);
            local v185 = GemFinish.SurfaceIn(v184, p180.Color);

            if v185 then
                local v186 = {
                    Part = v2,
                    Color = v2.Color,
                    Material = v2.Material,
                    Reflectance = v2.Reflectance,
                    Transparency = v2.Transparency,
                    Variant = v2.MaterialVariant
                };
                table.insert(v182.Base, v186);

                if v2:IsA("MeshPart") and v2.TextureID ~= "" then
                    v186.Texture = v2.TextureID;
                    v2.TextureID = "";
                end;

                local Material = v185.Material;
                local success, result = pcall(function() -- Line: 86
                    -- upvalues: Material (copy)
                    return Enum.Material[Material];
                end);

                if not success then
                    result = nil;
                end;

                v2.Material = result or v2.Material;
                v2.MaterialVariant = v184 ~= "gem" and "" or v183;
                local Color = v185.Color;
                v2.Color = Color3.fromRGB(Color[1], Color[2], Color[3]);
                v2.Reflectance = v182.Preview and 0 or v185.Reflectance;
            end;
        end;
    end;

    local v187 = p181.Host or v182.Base[1] and v182.Base[1].Part;

    if v187 and (not v182.Preview and p181.Light ~= false) then
        v182.Extra = u1.Aura(v187, "Instrument", {
            Lamp = p181.Lamp,
            Spark = p181.Spark,
            Color = p180.Color
        });
        local Brightness = v182.Extra[1].Brightness;
        v182.Light = v182.Extra[1];
        v182.LightBase = Brightness;
    end;

    return v182;
end;

function u1.PaintFinish(p188, p189, p190) -- Line: 836
    -- upvalues: Progression (copy), GemFinish (copy), variant (copy), FinishMesh (copy), u1 (copy), without (copy), FinishRules (copy), paintGem (copy)
    local v191 = p190 or {};

    if not (p188 and (type(p189) == "table" and (p189.Effect or p189.Colors and p189.Colors[1]))) then
        return nil;
    end;

    local v192;

    if p189.Of then
        v192 = Progression.CosmeticById[p189.Of];
    else
        v192 = nil;
    end;

    if v192 and GemFinish.Ready(v192.Gem, variant) then
        local v193 = FinishMesh.TemplateOf(p189);

        if v193 and v193.Name == p189.Id then
            if GemFinish.Ready(p189.Gem, variant) then
                v192 = p189;
            end;
        end;
    else
        v192 = p189;
    end;

    local v194 = u1.FinishSets(p188, v192, v191.AllDetail);
    local v195 = nil;
    local v196 = nil;

    if v192.Mesh == true and not v191.AllDetail then
        local success, result = pcall(FinishMesh.Prepare, p188, v192);

        if success and result then
            if next(result.Shells) == nil then
                v195 = result;
            else
                v196 = v194.Main;
                local v197 = without(v194.Main, result.Shells);
                local v198 = without(v194.Detail, result.Shells);
                v194.Main = v197;
                v194.Detail = v198;
                v195 = result;
            end;
        elseif not success then
            warn("[JBS] finish mesh:", result);
        end;
    end;

    local table_clone_ret = table.clone(v191);
    table_clone_ret.AllDetail = nil;
    local Bodied = v194.Bodied;
    table_clone_ret.Trim = v194.Trim;
    table_clone_ret.Bodied = Bodied;
    table_clone_ret.Whole = v196 or table_clone_ret.Whole;
    local v199 = FinishRules.SparkFrom[p188:GetAttribute("InstrumentId") or ""];
    local Spark = table_clone_ret.Spark;

    if not Spark then
        if v199 then
            Spark = p188:FindFirstChild(v199, true);
        else
            Spark = nil;
        end;
    end;

    table_clone_ret.Spark = Spark;
    local v200 = GemFinish.Ready(v192.Gem, variant);
    local v201;

    if v200 then
        v201 = paintGem(v194, p188:GetAttribute("InstrumentId"), v192, table_clone_ret);
    else
        v201 = u1.Paint(v194.Main, v192, table_clone_ret);
    end;

    if #v194.Detail > 0 and not v200 then
        v201 = v201 or {
            Base = {},
            Extra = {},
            Item = v192,
            Preview = v191.Preview == true
        };
        v201.Static = {};

        for _, v in v194.Detail do
            table.insert(v201.Static, {
                Part = v,
                Color = v.Color,
                Material = v.Material,
                Reflectance = v.Reflectance,
                Transparency = v.Transparency
            });
            local Color = v.Color;
            v.Color = Color3.new(FinishRules.DetailColor(v192, Color.R, Color.G, Color.B));
        end;
    end;

    if v195 then
        v201 = v201 or {
            Base = {},
            Extra = {},
            Item = v192,
            Preview = v191.Preview == true
        };
        local success, result = pcall(FinishMesh.Apply, v201, p188, v195);

        if not success then
            warn("[JBS] finish mesh:", result);
        end;
    end;

    return v201;
end;

function u1.Refresh(p202) -- Line: 892
    -- upvalues: drawStep (copy), u2 (ref)
    local success, result = pcall(function() -- Line: 44
        -- upvalues: u2 (ref)
        local v203;

        if u2 == nil then
            v203 = false;
        else
            v203 = u2.Get().ReducedMotion == true;
        end;

        return v203;
    end);

    if success then
        success = result == true;
    end;

    drawStep(p202, success and 0 or os.clock());
end;

function u1.Clear(p204) -- Line: 899
    -- upvalues: u26 (copy), setGlow (copy), putTube (copy)
    if not p204 then
        return;
    end;

    p204.Cleared = true;
    u26[p204] = nil;

    for _, v in p204.Extra do
        v:Destroy();
    end;

    for _, v in p204.Base do
        local Part = v.Part;
        local Material = v.Material;
        local Reflectance = v.Reflectance;
        local Transparency = v.Transparency;
        Part.Color = v.Color;
        Part.Material = Material;
        Part.Reflectance = Reflectance;
        Part.Transparency = Transparency;

        if v.Texture ~= nil then
            Part.TextureID = v.Texture;
            v.Texture = nil;
        end;

        if v.Variant ~= nil then
            Part.MaterialVariant = v.Variant;
        end;
    end;

    for _, v in p204.Static or {} do
        local Part = v.Part;
        local Material = v.Material;
        local Reflectance = v.Reflectance;
        local Transparency = v.Transparency;
        Part.Color = v.Color;
        Part.Material = Material;
        Part.Reflectance = Reflectance;
        Part.Transparency = Transparency;
    end;

    for _, v in p204.Glow or {} do
        if v.SA and v.SA.Parent then
            pcall(setGlow, v.SA, v.Strength or 0);
        end;
    end;

    for _, v in p204.Lines or {} do
        for i, v2 in v.Was or {} do
            if i.Parent then
                pcall(putTube, i, v2);
            end;
        end;

        v.Was = nil;
    end;

    local Hidden = p204.Hidden;
    p204.Hidden = nil;

    for i = #(Hidden or {}), 1, -1 do
        local u205 = Hidden[i];
        pcall(function() -- Line: 940
            -- upvalues: u205 (copy)
            u205[1][u205[2]] = u205[3];
        end);
        local _ = i;
    end;
end;

function u1.DevState() -- Line: 947
    -- upvalues: u26 (copy), u28 (copy), u27 (ref)
    local v206 = 0;
    local v207 = 0;
    local v208 = 0;
    local v209 = 0;
    local v210 = 0;

    for i in u26 do
        v206 = v206 + 1;
        v207 = v207 + #i.Base;
        local v211 = i.Holder and u28[i.Holder];

        if v211 == "Hold" then
            v210 = v210 + 1;
        elseif v211 == "Slow" then
            v209 = v209 + 1;
        elseif i.Preview then
            v208 = v208 + 1;
        end;
    end;

    local v212 = 0;

    for _ in u28 do
        v212 = v212 + 1;
    end;

    return {
        Animated = v206,
        Parts = v207,
        Loop = u27 ~= nil,
        Paced = {
            Holders = v212,
            Held = v210,
            Slow = v209,
            PreviewsLive = v208
        }
    };
end;

return u1;