-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local DressMesh = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("DressMesh"));
local u1 = {
    Attr = "JBS_Adorn",
    ChairHides = "Seat,FrontLeg,BackPost,Backrest",
    StandHides = "Front,Frame,Desk,Foot"
};
local u2 = {
    Seat = true,
    Backrest = true,
    BackPost = true,
    FrontLeg = true
};
local u3 = {
    Front = true,
    Frame = true,
    Desk = true,
    Foot = true
};
local u4 = { "Chair", "Stand" };

local function vec3(p5) -- Line: 37
    return typeof(p5) == "Vector3" and { p5.X, p5.Y, p5.Z } or (type(p5) == "table" and (type(p5[1]) == "number" and (type(p5[2]) == "number" and type(p5[3]) == "number")) and { p5[1], p5[2], p5[3] } or nil);
end;

u1.Vec3 = vec3;

function u1.Fit(p6, p7, p8) -- Line: 49
    -- upvalues: DressMesh (copy)
    if not (p6 and p7) then
        return nil;
    end;

    for i = 1, 3 do
        if type(p6[i]) ~= "number" or (type(p7[i]) ~= "number" or (p6[i] <= 0 or p7[i] <= 0)) then
            return nil;
        end;

        local _ = i;
    end;

    local v9 = { p6[1] / p7[1], p6[2] / p7[2], p6[3] / p7[3] };

    if p8 == "Uniform" then
        local math_min_ret = math.min(v9[1], v9[2], v9[3]);
        v9 = { math_min_ret, math_min_ret, math_min_ret };
    end;

    if DressMesh.ScaleOk({ math.min(v9[1], v9[2], v9[3]), (math.max(v9[1], v9[2], v9[3])) }, false) then
        return v9;
    end;

    return nil;
end;

function u1.NameSet(p10, p11) -- Line: 70
    local v12 = {};
    local string_gmatch = string.gmatch;

    if type(p10) ~= "string" then
        p10 = p11;
    end;

    for i in string_gmatch(p10, "[^,%s]+") do
        v12[i] = true;
    end;

    return v12;
end;

function u1.SideOf(p13, p14) -- Line: 80
    -- upvalues: u2 (copy), u3 (copy)
    if type(p13) == "string" then
        if string.sub(p13, 1, 5) == "Chair" then
            return "Chair";
        end;

        if string.sub(p13, 1, 5) == "Stand" then
            return "Stand";
        end;
    end;

    return u2[p14] and "Chair" or (u3[p14] and "Stand" or nil);
end;

function u1.Plan(p15, p16) -- Line: 100
    -- upvalues: vec3 (copy), u1 (copy), u4 (copy)
    if type(p15) ~= "table" or (type(p15.Pieces) ~= "table" or type(p16) ~= "table") then
        return nil;
    end;

    local v17 = {};

    for _, v in p16 do
        if type(v) == "table" and (type(v.Name) == "string" and v17[v.Name] == nil) then
            v17[v.Name] = vec3(v.Size) or false;
        end;
    end;

    local v18 = {
        Chair = false,
        Stand = false
    };
    local v19 = {
        Chair = {},
        Stand = {}
    };

    for i, v in p15.Pieces do
        local v20 = u1.SideOf(v.Name, v.Host);

        if v20 and not v18[v20] then
            local v21;

            if type(v.Host) == "string" then
                v21 = v17[v.Host] or nil;
            else
                v21 = nil;
            end;

            local v22 = vec3(v.RefSize);
            local v23 = vec3(v.Offset);
            local v24 = vec3(v.Size);

            if v21 then
                v21 = u1.Fit(v21, v22, v.Fit);
            end;

            if v21 and (v23 and (v24 and (v24[1] > 0 and (v24[2] > 0 and v24[3] > 0)))) then
                local v25 = v19[v20];
                local v26 = {
                    Index = i,
                    Name = v.Name,
                    Side = v20,
                    Host = v.Host,
                    K = v21,
                    Size = { v24[1] * v21[1], v24[2] * v21[2], v24[3] * v21[3] },
                    Offset = { v23[1] * v21[1], v23[2] * v21[2], v23[3] * v21[3] },
                    Turn = type(v.Turn) ~= "number" and 0 or v.Turn
                };
                table.insert(v25, v26);
            else
                v18[v20] = true;
            end;
        end;
    end;

    local v27 = {
        Hide = {
            Chair = u1.NameSet(p15.ChairHides, u1.ChairHides),
            Stand = u1.NameSet(p15.StandHides, u1.StandHides)
        }
    };
    local v28 = false;

    for _, v in u4 do
        if not v18[v] and #v19[v] > 0 then
            v27[v] = v19[v];
            v28 = true;
        end;
    end;

    if v28 then
        return v27;
    end;

    return nil;
end;

function u1.TemplateOf(p29) -- Line: 143
    -- upvalues: ReplicatedStorage (copy)
    if type(p29) ~= "table" or (p29.Mesh ~= true or type(p29.Id) ~= "string") then
        return nil;
    end;

    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Looks");
    end;

    for _, v in { p29.Id, p29.Of } do
        local v30;

        if JBSAssets then
            v30 = JBSAssets:FindFirstChild(v);
        else
            v30 = JBSAssets;
        end;

        if v30 and v30:FindFirstChildWhichIsA("MeshPart") then
            return v30;
        end;
    end;

    return nil;
end;

function u1.Describe(p31) -- Line: 159
    -- upvalues: vec3 (copy)
    local v32 = {
        ChairHides = p31:GetAttribute("ChairHides"),
        StandHides = p31:GetAttribute("StandHides"),
        Pieces = {}
    };

    for _, child in p31:GetChildren() do
        if child:IsA("MeshPart") then
            local Pieces = v32.Pieces;
            local v33 = {
                Name = child.Name,
                Host = child:GetAttribute("Host"),
                RefSize = child:GetAttribute("RefSize"),
                Offset = child:GetAttribute("Offset"),
                Turn = child:GetAttribute("Turn"),
                Fit = child:GetAttribute("Fit"),
                Size = vec3(child.Size),
                Part = child
            };
            table.insert(Pieces, v33);
        end;
    end;

    return v32;
end;

function u1.Attach(p34, p35, p36, p37) -- Line: 175
    -- upvalues: u1 (copy)
    local v38 = p34:Clone();
    v38:SetAttribute(u1.Attr, true);
    local v39 = CFrame.new(p36.Offset[1], p36.Offset[2], p36.Offset[3]) * CFrame.Angles(0, math.rad(p36.Turn or 0), 0);
    v38.Size = Vector3.new(p36.Size[1], p36.Size[2], p36.Size[3]);
    v38.CanCollide = false;
    v38.CanTouch = false;
    v38.CanQuery = false;
    v38.CastShadow = false;
    v38.Massless = true;
    v38.Anchored = p35.Anchored;
    v38.CFrame = p35.CFrame * v39;

    if not p35.Anchored then
        local Weld = Instance.new("Weld");
        Weld.Name = u1.Attr;
        Weld.Part0 = p35;
        Weld.Part1 = v38;
        Weld.C0 = v39;
        Weld.Parent = v38;
    end;

    v38.Parent = p37 or p35;

    return v38;
end;

function u1.Hide(p40, p41) -- Line: 194
    p40.Hidden = p40.Hidden or {};
    table.insert(p40.Hidden, { p41, "Transparency", p41.Transparency });
    p41.Transparency = 1;

    for _, child in p41:GetChildren() do
        if child:IsA("SurfaceGui") and child.Enabled then
            table.insert(p40.Hidden, { child, "Enabled", true });
            child.Enabled = false;
        elseif child:IsA("Decal") and child.Transparency < 1 then
            table.insert(p40.Hidden, { child, "Transparency", child.Transparency });
            child.Transparency = 1;
        end;
    end;
end;

local function undo(p42) -- Line: 210
    for _, v in p42.Extra do
        pcall(v.Destroy, v);
    end;

    for i = #(p42.Hidden or {}), 1, -1 do
        local u43 = p42.Hidden[i];
        pcall(function() -- Line: 216
            -- upvalues: u43 (copy)
            u43[1][u43[2]] = u43[3];
        end);
        local _ = i;
    end;

    p42.Hidden = nil;
end;

function u1.IsPart(p44) -- Line: 224
    local v45;

    if typeof(p44) == "Instance" then
        v45 = p44:IsA("BasePart");
    else
        v45 = false;
    end;

    return v45;
end;

function u1.Apply(u46, p47, p48) -- Line: 230
    -- upvalues: u1 (copy), vec3 (copy), u4 (copy), undo (copy)
    local v49 = u1.TemplateOf(p47);

    if not v49 or type(u46) ~= "table" then
        return nil;
    end;

    local u50 = u1.Describe(v49);
    local u51 = {};
    local v52 = {};

    for _, v in u46 do
        if u1.IsPart(v) and not u51[v.Name] then
            u51[v.Name] = v;
            local v53 = {
                Name = v.Name,
                Size = vec3(v.Size)
            };
            table.insert(v52, v53);
        end;
    end;

    local u54 = u1.Plan(u50, v52);

    if not u54 then
        return nil;
    end;

    local u55 = {
        Mesh = "Stand",
        Base = {},
        Extra = {},
        Hidden = {},
        HiddenSet = {},
        Item = p47,
        Preview = p48 == true,
        Sides = {}
    };
    local success, result = pcall(function() -- Line: 248
        -- upvalues: u4 (ref), u54 (copy), u55 (copy), u1 (ref), u50 (copy), u51 (copy), u46 (copy)
        for _, v in u4 do
            local v56 = u54[v];

            if v56 then
                local v57 = v;

                for _, v2 in v56 do
                    table.insert(u55.Extra, u1.Attach(u50.Pieces[v2.Index].Part, u51[v2.Host], v2));
                end;

                for _, v2 in u46 do
                    if u54.Hide[v57][v2.Name] and not u55.HiddenSet[v2] then
                        u55.HiddenSet[v2] = true;
                        u1.Hide(u55, v2);
                    end;
                end;

                u55.Sides[v57] = #v56;
            end;
        end;
    end);

    if success then
        return u55;
    end;

    undo(u55);
    warn("[JBS] stand mesh:", result);

    return nil;
end;

function u1.Compose(p58, p59, p60, p61) -- Line: 279
    -- upvalues: u1 (copy)
    local v62 = nil;

    if type(p59) == "table" and p59.Mesh == true then
        local success, result = pcall(u1.Apply, p58, p59, p60);

        if success then
            if result then
                v62 = result;
                p58 = {};

                for _, v in p58 do
                    if not result.HiddenSet[v] then
                        table.insert(p58, v);
                    end;
                end;
            end;
        else
            warn("[JBS] stand mesh:", result);
        end;
    end;

    local v63 = p61(p58, p59, p60);

    if v62 then
        v63 = v63 or {};
        table.insert(v63, v62);
    end;

    return v63;
end;

return u1;