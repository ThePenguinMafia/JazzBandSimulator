-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local DressMesh = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("DressMesh"));
local u5 = {
    Attr = "JBS_Adorn",
    Folder = "JBS_FinishMesh",

    Defer = function(p1) -- Line: 33
        task.defer(p1);
    end,

    New = function(p2) -- Line: 36
        return Instance.new(p2);
    end,

    HostIndexOf = function(p3, p4) -- Line: 42, Name: HostIndexOf
        if type(p4) ~= "number" or p4 < 1 then
            return nil;
        end;

        if p3 == nil then
            return p4 == 1 and 1 or nil;
        end;

        if type(p3) == "number" and (p3 == math.floor(p3) and (p3 >= 1 and p4 >= p3)) then
            return p3;
        end;

        return nil;
    end
};

local function vec3(p6) -- Line: 56
    return typeof(p6) == "Vector3" and { p6.X, p6.Y, p6.Z } or (type(p6) == "table" and (type(p6[1]) == "number" and (type(p6[2]) == "number" and type(p6[3]) == "number")) and { p6[1], p6[2], p6[3] } or nil);
end;

function u5.Fit(p7, p8) -- Line: 66
    -- upvalues: DressMesh (copy)
    if not (p7 and p8) then
        return nil;
    end;

    for i = 1, 3 do
        if type(p7[i]) ~= "number" or (type(p8[i]) ~= "number" or (p7[i] <= 0 or p8[i] <= 0)) then
            return nil;
        end;

        local _ = i;
    end;

    local v9 = { p7[1] / p8[1], p7[2] / p8[2], p7[3] / p8[3] };

    if DressMesh.ScaleOk({ math.min(v9[1], v9[2], v9[3]), (math.max(v9[1], v9[2], v9[3])) }, false) then
        return v9;
    end;

    return nil;
end;

function u5.Plan(p10, p11) -- Line: 87
    -- upvalues: vec3 (copy), u5 (copy)
    if type(p10) ~= "table" or (type(p10.Pieces) ~= "table" or type(p11) ~= "table") then
        return nil;
    end;

    local InstrumentId = p11.InstrumentId;

    if type(InstrumentId) ~= "string" or InstrumentId == "" then
        return nil;
    end;

    local v12 = {};

    for _, v in p11.Parts or {} do
        if type(v) == "table" and type(v.Name) == "string" then
            local v13 = v12[v.Name];

            if not v13 then
                v13 = {};
                v12[v.Name] = v13;
            end;

            local v14 = vec3(v.Size) or false;
            table.insert(v13, v14);
        end;
    end;

    local v15 = {};
    local v16 = {};

    for i, v in p10.Pieces do
        if v.Instrument == InstrumentId then
            local Host = v.Host;
            local v17;

            if type(Host) == "string" then
                v17 = v12[Host];
            else
                v17 = nil;
            end;

            local v18 = u5.HostIndexOf(v.HostIndex, v17 and #v17 or 0);
            local v19;

            if v18 then
                v19 = v17[v18];
            else
                v19 = v18;
            end;

            if not v19 then
                return nil;
            end;

            local v20 = u5.Fit(v19, (vec3(v.RefSize)));
            local v21 = vec3(v.Offset);
            local v22 = vec3(v.Size);

            if not (v20 and (v21 and (v22 and (v22[1] > 0 and (v22[2] > 0 and v22[3] > 0))))) then
                return nil;
            end;

            local v23 = v.Mode == "Shell" and "Shell" or "Add";

            if v23 == "Shell" then
                local v24 = Host .. "#" .. v18;

                if v15[v24] then
                    return nil;
                end;

                v15[v24] = true;
            end;

            local v25 = {
                Index = i,
                Name = v.Name,
                Host = Host,
                HostIndex = v18,
                Mode = v23,
                K = v20,
                Size = { v22[1] * v20[1], v22[2] * v20[2], v22[3] * v20[3] },
                Offset = { v21[1] * v20[1], v21[2] * v20[2], v21[3] * v20[3] },
                Turn = type(v.Turn) ~= "number" and 0 or v.Turn
            };
            table.insert(v16, v25);
        end;
    end;

    if #v16 > 0 then
        return v16;
    end;

    return nil;
end;

function u5.IsAdorn(p26) -- Line: 142
    -- upvalues: u5 (copy)
    local v27;

    if p26:GetAttribute(u5.Attr) == true then
        v27 = true;
    elseif p26.Parent == nil then
        v27 = false;
    else
        v27 = p26.Parent.Name == u5.Folder;
    end;

    return v27;
end;

function u5.TemplateOf(p28) -- Line: 146
    -- upvalues: ReplicatedStorage (copy)
    if type(p28) ~= "table" or (p28.Mesh ~= true or type(p28.Id) ~= "string") then
        return nil;
    end;

    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Looks");
    end;

    for _, v in { p28.Id, p28.Of } do
        local v29;

        if JBSAssets then
            v29 = JBSAssets:FindFirstChild(v);
        else
            v29 = JBSAssets;
        end;

        if v29 and v29:FindFirstChildWhichIsA("MeshPart") then
            return v29;
        end;
    end;

    return nil;
end;

function u5.Describe(p30) -- Line: 161
    -- upvalues: vec3 (copy)
    local v31 = {
        Pieces = {}
    };

    for _, child in p30:GetChildren() do
        if child:IsA("MeshPart") then
            local Pieces = v31.Pieces;
            local v32 = {
                Name = child.Name,
                Instrument = child:GetAttribute("Instrument"),
                Host = child:GetAttribute("Host"),
                HostIndex = child:GetAttribute("HostIndex"),
                Mode = child:GetAttribute("Mode"),
                RefSize = child:GetAttribute("RefSize"),
                Offset = child:GetAttribute("Offset"),
                Turn = child:GetAttribute("Turn"),
                Size = vec3(child.Size),
                Part = child
            };
            table.insert(Pieces, v32);
        end;
    end;

    return v31;
end;

function u5.HostFor(p33, p34) -- Line: 176
    local v35 = p33 and p33.HostOf and p33.HostOf[p34.Host];

    return v35 and v35[p34.HostIndex or 1] or nil;
end;

function u5.Prepare(p36, p37) -- Line: 183
    -- upvalues: u5 (copy), vec3 (copy)
    local v38 = u5.TemplateOf(p37);

    if not (v38 and p36) then
        return nil;
    end;

    local Attribute = p36:GetAttribute("InstrumentId");

    if type(Attribute) ~= "string" then
        return nil;
    end;

    local v39 = u5.Describe(v38);
    local v40 = {};

    for _, v in v39.Pieces do
        if v.Instrument == Attribute and type(v.Host) == "string" then
            v40[v.Host] = true;
        end;
    end;

    if next(v40) == nil then
        return nil;
    end;

    local v41 = {};
    local v42 = {};

    for _, descendant in p36:GetDescendants() do
        if descendant:IsA("BasePart") and (v40[descendant.Name] and not u5.IsAdorn(descendant)) then
            local v43 = {
                Name = descendant.Name,
                Size = vec3(descendant.Size)
            };
            table.insert(v41, v43);
            local v44 = v42[descendant.Name];

            if not v44 then
                v44 = {};
                v42[descendant.Name] = v44;
            end;

            table.insert(v44, descendant);
        end;
    end;

    local v45 = u5.Plan(v39, {
        InstrumentId = Attribute,
        Parts = v41
    });

    if not v45 then
        return nil;
    end;

    local v46 = {
        Entries = v45,
        Pieces = v39.Pieces,
        HostOf = v42,
        Shells = {}
    };

    for _, v in v45 do
        if v.Mode == "Shell" then
            v46.Shells[u5.HostFor(v46, v)] = true;
        end;
    end;

    return v46;
end;

local function attach(p47, p48, p49, p50) -- Line: 229
    -- upvalues: u5 (copy)
    local v51 = p47:Clone();
    v51:SetAttribute(u5.Attr, true);
    local v52 = CFrame.new(p49.Offset[1], p49.Offset[2], p49.Offset[3]) * CFrame.Angles(0, math.rad(p49.Turn or 0), 0);
    v51.Size = Vector3.new(p49.Size[1], p49.Size[2], p49.Size[3]);
    v51.CanCollide = false;
    v51.CanTouch = false;
    v51.CanQuery = false;
    v51.CastShadow = false;
    v51.Massless = true;
    v51.Anchored = p48.Anchored;
    v51.CFrame = p48.CFrame * v52;

    if not p48.Anchored then
        local v53 = u5.New("Weld");
        v53.Name = u5.Attr;
        v53.Part0 = p48;
        v53.Part1 = v51;
        v53.C0 = v52;
        v53.Parent = v51;
    end;

    v51.Parent = p50;

    return v51;
end;

function u5.Apply(u54, u55, p56) -- Line: 249
    -- upvalues: u5 (copy), attach (copy)
    local u57 = p56 or u5.Prepare(u55, u54.Item);

    if not u57 then
        return false;
    end;

    u54.Hidden = u54.Hidden or {};
    local u58 = {};

    for i in u57.Shells do
        local v59 = { i, "Transparency", i.Transparency };
        table.insert(u54.Hidden, v59);
        table.insert(u58, v59);
        i.Transparency = 1;
    end;

    u54.Mesh = "Finish";
    u5.Defer(function() -- Line: 263
        -- upvalues: u54 (copy), u5 (ref), u57 (ref), u55 (copy), attach (ref), u58 (copy)
        if u54.Cleared then
            return;
        end;

        local u60 = u5.New("Folder");
        u60.Name = u5.Folder;
        table.insert(u54.Extra, u60);
        local success, result = pcall(function() -- Line: 270
            -- upvalues: u57 (ref), u5 (ref), u55 (ref), u54 (ref), attach (ref), u60 (copy)
            for _, v in u57.Entries do
                local v61 = u5.HostFor(u57, v);

                if v61 and v61:IsDescendantOf(u55) then
                    local Extra = u54.Extra;
                    local v62 = attach(u57.Pieces[v.Index].Part, v61, v, u60);
                    table.insert(Extra, v62);
                end;
            end;

            u60.Parent = u55;
        end);

        if not success then
            u60:Destroy();

            for _, v in u58 do
                pcall(function() -- Line: 283
                    -- upvalues: v (copy)
                    v[1][v[2]] = v[3];
                end);
            end;

            warn("[JBS] finish mesh:", result);
        end;
    end);

    return true;
end;

return u5;