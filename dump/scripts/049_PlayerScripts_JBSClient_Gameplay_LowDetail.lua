-- Decompiled with Potassium's decompiler.

local Lighting = game:GetService("Lighting");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Config = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Config"));
local Detail = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Detail"));
local u1 = {
    SignRange = 55
};
local u2 = {
    JoinBandBoard = true
};

function u1.HeavyDecor(p3) -- Line: 45
    if type(p3) == "string" then
        return (string.find(p3, "Garland", 1, true) ~= nil or string.match(p3, "^StringLights_8") ~= nil) and true or p3 == "Ornament_Cluster";
    end;

    return false;
end;

local u4 = false;
local u5 = false;
local u6 = nil;
local u7 = {};

local function keep(p8, p9, p10) -- Line: 58
    if p8:GetAttribute("JBS_LowDetailWas") == nil then
        local v11 = p8[p9];

        if v11 == p10 then
            return;
        end;

        p8:SetAttribute("JBS_LowDetailWas", v11);
    end;

    if p8[p9] ~= p10 then
        p8[p9] = p10;
    end;
end;

local function putBack(p12, p13, p14) -- Line: 72
    local Attribute = p12:GetAttribute("JBS_LowDetailWas");

    if Attribute == nil then
        return;
    end;

    p12:SetAttribute("JBS_LowDetailWas", nil);

    if p12[p13] == p14 then
        p12[p13] = Attribute;
    end;
end;

local function visit(p15, p16) -- Line: 83
    -- upvalues: u4 (ref), keep (copy), putBack (copy)
    local v17, v18 = p15(p16);

    if v17 == nil then
        return;
    end;

    local v19;

    if u4 then
        v19 = keep;
    else
        v19 = putBack;
    end;

    local success, result = pcall(v19, p16, v17, v18);

    if not success then
        warn("[JBS] low detail: " .. p16:GetFullName() .. ": " .. tostring(result));
    end;
end;

local function sweep(p20, p21) -- Line: 94
    -- upvalues: visit (copy)
    for _, descendant in p20:GetDescendants() do
        visit(p21, descendant);
    end;
end;

local function bloomRule(p22) -- Line: 101
    if p22.Name == "JBS_Bloom" and p22:IsA("PostEffect") then
        return "Enabled", false;
    end;

    return nil;
end;

local function lightRule(p23) -- Line: 108
    if p23:IsA("Light") then
        return "Shadows", false;
    end;

    return nil;
end;

local function signRule(p24) -- Line: 115
    -- upvalues: u2 (copy), u1 (copy)
    if p24:IsA("SurfaceGui") and not (p24.Parent and u2[p24.Parent.Name]) and (p24.MaxDistance <= 0 or p24.MaxDistance > u1.SignRange or p24:GetAttribute("JBS_LowDetailWas") ~= nil) then
        return "MaxDistance", u1.SignRange;
    end;

    return nil;
end;

local function xmasRule(u25) -- Line: 126
    -- upvalues: u1 (copy)
    return function(p26) -- Line: 127
        -- upvalues: u25 (copy), u1 (ref)
        if p26:IsA("BasePart") then
            local v27 = p26:FindFirstAncestorWhichIsA("Model");

            if v27 and (v27 ~= u25 and (u1.HeavyDecor(v27.Name) and not string.find(p26.Name, "Wreath", 1, true))) then
                return "LocalTransparencyModifier", 1;
            end;
        elseif p26:IsA("ParticleEmitter") then
            return "Enabled", false;
        end;

        return nil;
    end;
end;

local function register(u28, u29) -- Line: 142
    -- upvalues: u7 (copy), u4 (ref), visit (copy)
    if u7[u28] then
        return;
    end;

    u7[u28] = u29;
    u28.DescendantAdded:Connect(function(p30) -- Line: 147
        -- upvalues: u4 (ref), u7 (ref), u28 (copy), visit (ref), u29 (copy)
        if u4 and u7[u28] then
            visit(u29, p30);
        end;
    end);

    if u4 then
        for _, descendant in u28:GetDescendants() do
            visit(u29, descendant);
        end;
    end;
end;

local function child(p31, u32, u33) -- Line: 158
    for _, child in p31:GetChildren() do
        if child.Name == u32 then
            u33(child);
        end;
    end;

    p31.ChildAdded:Connect(function(p34) -- Line: 164
        -- upvalues: u32 (copy), u33 (copy)
        if p34.Name == u32 then
            u33(p34);
        end;
    end);
end;

local function set(p35) -- Line: 171
    -- upvalues: u4 (ref), Config (copy), Lighting (copy), u6 (ref), u7 (copy), visit (copy)
    local v36 = p35 == true;

    if v36 == u4 then
        return;
    end;

    u4 = v36;

    if u4 then
        if Config.LowDetailShadows ~= false and Lighting.GlobalShadows == true then
            u6 = true;
            Lighting.GlobalShadows = false;
        end;
    elseif u6 ~= nil then
        if Lighting.GlobalShadows == false then
            Lighting.GlobalShadows = u6;
        end;

        u6 = nil;
    end;

    for i, v in u7 do
        if i:IsDescendantOf(game) then
            local v37 = v;

            for _, descendant in i:GetDescendants() do
                visit(v37, descendant);
            end;
        else
            u7[i] = nil;
        end;
    end;
end;

function u1.Start() -- Line: 197
    -- upvalues: u5 (ref), Lighting (copy), bloomRule (copy), u7 (copy), u4 (ref), visit (copy), child (copy), lightRule (copy), u1 (copy), signRule (copy), Detail (copy), set (copy)
    if u5 then
        return;
    end;

    u5 = true;
    local u38 = Lighting;
    local u39 = bloomRule;

    if not u7[u38] then
        u7[u38] = u39;
        u38.DescendantAdded:Connect(function(p40) -- Line: 147
            -- upvalues: u4 (ref), u7 (ref), u38 (copy), visit (ref), u39 (copy)
            if u4 and u7[u38] then
                visit(u39, p40);
            end;
        end);

        if u4 then
            for _, descendant in u38:GetDescendants() do
                visit(u39, descendant);
            end;
        end;
    end;

    child(workspace, "JBS_SoloSpot", function(u41) -- Line: 203
        -- upvalues: lightRule (ref), u7 (ref), u4 (ref), visit (ref)
        local u42 = lightRule;

        if u7[u41] then
            return;
        end;

        u7[u41] = u42;
        u41.DescendantAdded:Connect(function(p43) -- Line: 147
            -- upvalues: u4 (ref), u7 (ref), u41 (copy), visit (ref), u42 (copy)
            if u4 and u7[u41] then
                visit(u42, p43);
            end;
        end);

        if u4 then
            for _, descendant in u41:GetDescendants() do
                visit(u42, descendant);
            end;
        end;
    end);
    task.spawn(function() -- Line: 206
        -- upvalues: child (ref), u1 (ref), u7 (ref), u4 (ref), visit (ref), signRule (ref), lightRule (ref)
        local JazzClub = workspace:WaitForChild("JazzClub", 60);

        if not JazzClub then
            return;
        end;

        child(JazzClub, "Xmas", function(u44) -- Line: 211
            -- upvalues: u1 (ref), u7 (ref), u4 (ref), visit (ref)
            local function u47(p45) -- Line: 127
                -- upvalues: u44 (copy), u1 (ref)
                if p45:IsA("BasePart") then
                    local v46 = p45:FindFirstAncestorWhichIsA("Model");

                    if v46 and (v46 ~= u44 and (u1.HeavyDecor(v46.Name) and not string.find(p45.Name, "Wreath", 1, true))) then
                        return "LocalTransparencyModifier", 1;
                    end;
                elseif p45:IsA("ParticleEmitter") then
                    return "Enabled", false;
                end;

                return nil;
            end;

            if u7[u44] then
                return;
            end;

            u7[u44] = u47;
            u44.DescendantAdded:Connect(function(p48) -- Line: 147
                -- upvalues: u4 (ref), u7 (ref), u44 (copy), visit (ref), u47 (copy)
                if u4 and u7[u44] then
                    visit(u47, p48);
                end;
            end);

            if u4 then
                for _, descendant in u44:GetDescendants() do
                    visit(u47, descendant);
                end;
            end;
        end);

        for _, v in { "Balcony", "Lobby" } do
            child(JazzClub, v, function(u49) -- Line: 215
                -- upvalues: signRule (ref), u7 (ref), u4 (ref), visit (ref)
                local u50 = signRule;

                if u7[u49] then
                    return;
                end;

                u7[u49] = u50;
                u49.DescendantAdded:Connect(function(p51) -- Line: 147
                    -- upvalues: u4 (ref), u7 (ref), u49 (copy), visit (ref), u50 (copy)
                    if u4 and u7[u49] then
                        visit(u50, p51);
                    end;
                end);

                if u4 then
                    for _, descendant in u49:GetDescendants() do
                        visit(u50, descendant);
                    end;
                end;
            end);
        end;

        child(JazzClub, "Stage", function(p52) -- Line: 219
            -- upvalues: child (ref), lightRule (ref), u7 (ref), u4 (ref), visit (ref)
            child(p52, "Lights", function(p53) -- Line: 220
                -- upvalues: child (ref), lightRule (ref), u7 (ref), u4 (ref), visit (ref)
                child(p53, "Soloist", function(u54) -- Line: 221
                    -- upvalues: lightRule (ref), u7 (ref), u4 (ref), visit (ref)
                    local u55 = lightRule;

                    if u7[u54] then
                        return;
                    end;

                    u7[u54] = u55;
                    u54.DescendantAdded:Connect(function(p56) -- Line: 147
                        -- upvalues: u4 (ref), u7 (ref), u54 (copy), visit (ref), u55 (copy)
                        if u4 and u7[u54] then
                            visit(u55, p56);
                        end;
                    end);

                    if u4 then
                        for _, descendant in u54:GetDescendants() do
                            visit(u55, descendant);
                        end;
                    end;
                end);
            end);
        end);
    end);
    Detail.Changed:Connect(set);
    set(Detail.Low());
end;

function u1.IsOn() -- Line: 231
    -- upvalues: u4 (ref)
    return u4;
end;

function u1.DevState() -- Line: 236
    -- upvalues: u7 (copy), Lighting (copy), u4 (ref), Detail (copy)
    local v57 = {
        Hidden = 0,
        Emitters = 0,
        Signs = 0,
        Shadows = 0,
        Effects = 0
    };

    for i in u7 do
        if i:IsDescendantOf(game) then
            for _, descendant in i:GetDescendants() do
                if descendant:GetAttribute("JBS_LowDetailWas") ~= nil then
                    local v58 = descendant:IsA("BasePart") and "Hidden" or (descendant:IsA("ParticleEmitter") and "Emitters" or (descendant:IsA("SurfaceGui") and "Signs" or (descendant:IsA("Light") and "Shadows" or "Effects")));
                    v57[v58] = v57[v58] + 1;
                end;
            end;
        end;
    end;

    local JBS_Bloom = Lighting:FindFirstChild("JBS_Bloom");
    local v59 = {
        On = u4,
        Low = Detail.Low(),
        Auto = Detail.Auto(),
        GlobalShadows = Lighting.GlobalShadows
    };
    local v60;

    if JBS_Bloom and JBS_Bloom:IsA("PostEffect") then
        v60 = JBS_Bloom.Enabled;
    else
        v60 = nil;
    end;

    v59.Bloom = v60;
    v59.Changed = v57;

    return v59;
end;

return u1;